DESTDIR ?= $(HOME)/bin
default: all

all:
		@echo Building dependency mustool
		$(MAKE) -C ./mustool
		cp ./mustool/must ./contrib/must
		@echo Building rio ...
		sbt assembly
		mkdir bin -p
		cp target/scala-3.9.0/rio-*.jar bin/.
		cat ./contrib/exec_dummy bin/rio-*.jar > bin/rio
		chmod +x bin/rio

native:
		sbt nativeImage
		cp target/native-image/rio bin/rio-native
		chmod +x bin/rio-native

install:
		install -m 0755 -d $(DESTDIR)
		install -m 0755 bin/rio $(DESTDIR)
		
clean:
		rm -rf target/
		rm -rf bin/
		$(MAKE) -C ./mustool clean
		
