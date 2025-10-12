# Define the Red Hat paths
APACHE_INCLUDES := -I/usr/include/httpd/
APR_INCLUDES := -I/usr/include/apr-1/

# Check for Debian/Ubuntu paths
ifneq (, $(shell test -d /usr/include/apache2 && echo "true"))
    APACHE_INCLUDES := -I/usr/include/apache2
    APR_INCLUDES := -I/usr/include/apr-1.0/
endif

CPPFLAGS := $(APACHE_INCLUDES) $(APR_INCLUDES) -fPIC

all: mod_vhost_limit.so

shm.o : shm.cpp
	g++ -c $(CPPFLAGS) -fPIC shm.cpp

mod_vhost_limit.o : mod_vhost_limit.cpp
	g++ -c $(CPPFLAGS) -fPIC mod_vhost_limit.cpp

mod_vhost_limit.so : mod_vhost_limit.o shm.o
	g++ -shared -o mod_vhost_limit.so mod_vhost_limit.o shm.o

clean:
	rm -rf mod_vhost_limit.o mod_vhost_limit.so shm.o

