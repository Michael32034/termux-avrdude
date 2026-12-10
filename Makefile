# This file contains code taken from Termux-serial-tty
# <https://github.com/MarkWllms/Termux-serial-tty>
BUILD-DIR := build/
SRC := src/

CXX := $(if $(V),,@)$(PREFIX)/bin/clang++$(SUFFIX)
LD  := $(if $(V),,@)$(PREFIX)/bin/clang++$(SUFFIX)

CPPFLAGS +=     \
	-Iinclude   \
	-std=c++14  \

build: ptyserial

./third-party/Termux-serial-tty/libusbuart.so:
	$(MAKE) -C ./third-party/Termux-serial-tty/ all

$(BUILD-DIR)/ptyserial.o: $(SRC)/ptyserial.cpp
	@echo "  Compiling" $(notdir $<)
	@mkdir -p $(BUILD-DIR)
	$(CXX) $(CPPFLAGS) -c -o $@ $<

$(BUILD-DIR)/ctrlwrapper.o: $(SRC)/ctrlwrapper.cpp
	@echo "  Compiling" $(notdir $<)
	@mkdir -p $(BUILD-DIR)
	$(CXX) $(CPPFLAGS) -c -o $@ $<


$(BUILD-DIR)/chips.o: $(SRC)/chips.cpp
	@echo "  Compiling" $(notdir $<)
	@mkdir -p $(BUILD-DIR)
	$(CXX) $(CPPFLAGS) -c -o $@ $<

ptyserial: $(BUILD-DIR)/ptyserial.o $(BUILD-DIR)/ctrlwrapper.o $(BUILD-DIR)/chips.o
	@echo "  Linking" $(notdir $@)
	$(LD) $(LDFLAGS)  -o $@ $^ -L./bin/ -lusbuart -lusb-1.0 $(shell pkg-config --libs libusb-1.0) 

install: ./third-party/Termux-serial-tty/libusbuart.so ptyserial
	mv ./third-party/Termux-serial-tty/bin/libusbuart.so "$(PREFIX)/lib/"
	mv ./ptyserial "$(HOME)/.local/bin/"
	cp ./termux_avrdude "$(HOME)/.local/bin/"

uninstall:
	rm "$(PREFIX)/usr/lib/libusbuart.so"

config:
	@echo "Configurating..."
	mkdir -p third-party
	[ -d "./third-party/Termux-serial-tty/" ] || \
		git clone https://github.com/MarkWllms/Termux-serial-tty third-party/Termux-serial-tty
	@echo "Success"
