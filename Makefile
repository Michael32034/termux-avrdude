# This file contains code taken from Termux-serial-tty
# <https://github.com/MarkWllms/Termux-serial-tty>
$(HOME)/.local/bin/termux-utb:
	$(MAKE) -C ./third-party/termux-utb/ config
	$(MAKE) -C ./third-party/termux-utb/ build
	$(MAKE) -C ./third-party/termux-utb/ install
	mv ./third-party/termux-utb/termux-utb "$(HOME)/.local/bin/"

install: $(HOME)/.local/bin/termux-utb
	cp ./termux-avrdude "$(HOME)/.local/bin/"
	$(MAKE) -C ./third-party/termux-utb/ install

uninstall:
	rm -f "$(HOME)/.local/bin/termux-avrdude"
	$(MAKE) -C ./third-party/termux-utb/ uninstall

config:
	@echo "Configurating..."
	mkdir -p third-party
	[ -d "./third-party/termux-utb/" ] || \
		git clone https://github.com/Michael32034/termux-utb.git third-party/termux-utb
	@echo "Success"

clean:
	rm -rf ./third-party/termux-utb/
