# Dockerfile -- the world, with nothing round it.
#
# Every other copy here has had to be run on something: a machine with a
# compiler in it, a clock, a home directory, other people's files. This one
# brings its own surroundings, and they are none. Put it beside world.c and say
#
#   docker build -t world .
#   docker run --rm world          one picture, and then the greeting
#   docker run --rm world 270      the same, turned to the longitude given
#   docker run --rm world 0 40     forty pictures, which is a day
#
# The world is made in one place and kept in another. The first is a workshop,
# and has everything in it. The second has the world in it.

# The workshop. A small mountain distribution, chosen because its sines can be
# packed up and taken along. A compiler is sent for and arrives with its
# luggage, some hundred and fifty megabytes, all of it needed for a minute.
FROM alpine:3 AS workshop
RUN apk add --no-cache build-base
COPY world.c /world.c
# -static: the sky is put inside the world, there being none where it is going.
RUN cc -static -Os -o /world /world.c -lm

# The workshop is now left behind, with the lights on. Nothing is done to it.
# It is simply not brought.

# The form's own word for an empty image, and it was not written here. This is
# the one world of which it can be said without boasting.
FROM scratch

# One file. There is no shell beside it, so nobody can go in and look round;
# no /tmp, no /home, no users, no root in any sense that would console one.
# There is no date, and the world does not ask. Elsewhere is not installed.
COPY --from=workshop /world /world

LABEL org.opencontainers.image.title="world" \
      org.opencontainers.image.description="hello world" \
      org.opencontainers.image.licenses="none were issued"

# Nobody in particular. The number is the one kept for nobody.
USER 65534

# Nothing is exposed. The world says its piece and has never listened for one.

# What is run, and what it is handed when you hand it nothing: a hundred and
# twenty degrees, which is the way round it would have chosen anyway. Whatever
# you put after the name goes in place of the second line.
ENTRYPOINT ["/world"]
CMD ["120"]

# It prints, and exits 0, and the container is then over. With --rm it is also
# gone, world and nothing together, and the image is found to be the size it
# was: under a megabyte, most of which is the sky.
