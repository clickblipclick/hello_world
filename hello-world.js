// <hello-world>
//
// An element. The web came with a hundred or so and was told it could have more, provided each new one
// had a hyphen in its name, so that nobody would mistake it for an original. This is the world's.
//
// To have it on a page of your own:
//
//   <script src="https://helloworldandthen.com/hello-world.js" async></script>
//   <hello-world>hello world</hello-world>
//
// What goes between the tags is yours and is put underneath, as a caption. If this file never arrives,
// or scripts are off, the caption is all there is: two words on a page, which is how the first one began,
// and it got on.
//
// It is a small one. Half the size across, the same land, the same light from up and to the left. It has
// no ship, no moon, no weather and no flags. Those did not fit through the tag. It takes its colour from
// the text round it and so will look at home anywhere, which the original has never managed.
//
// Attributes, all optional:
//
//   still        it does not turn. it also does not turn for anyone who has asked for less motion.
//   speed="2"    how many times faster than the original. negative runs it backwards, which harms nothing.
//   at="1.5"     which way it is facing to begin with, in radians east. the default is wherever it likes.
//
// It sends nothing anywhere and remembers nothing. It stops when it is off the screen or the tab is put
// away, having no reason to believe it is watched, and starts again when looked at.

(function () {
  if (!window.customElements || customElements.get('hello-world')) return;

  var W = 22, H = 11, RATE = 0.012;

  // The same few overlapping waves as the first world. Two worlds with one coastline are the same world.
  function land(lat, lon) {
    var v = Math.sin(lon * 2 + 1) * Math.cos(lat * 3)
          + Math.sin(lon * 5 + lat * 2) * 0.5
          + Math.cos(lon * 3 - lat * 4 + 2) * 0.4;
    return v > 0.35;
  }

  function picture(spin) {
    var out = '';
    for (var y = 0; y < H; y++) {
      var row = '';
      for (var x = 0; x < W; x++) {
        var nx = (x + 0.5) / W * 2 - 1, ny = (y + 0.5) / H * 2 - 1;
        var r2 = nx * nx + ny * ny;
        if (r2 > 1) { row += ' '; continue; }
        var nz = Math.sqrt(1 - r2);
        var lat = Math.asin(ny), lon = Math.atan2(nx, nz) + spin;
        var light = nx * -0.5 + ny * -0.4 + nz * 0.75;
        if (Math.abs(lat) > 1.15) row += light > 0.3 ? '*' : '+';
        else if (land(lat, lon)) row += light > 0.55 ? '#' : light > 0.2 ? 'o' : ':';
        else row += light > 0.5 ? '~' : light > 0.15 ? '-' : '.';
      }
      out += row.replace(/\s+$/, '') + (y < H - 1 ? '\n' : '');
    }
    return out;
  }

  var quiet = window.matchMedia ? matchMedia('(prefers-reduced-motion: reduce)') : { matches: false };

  function HelloWorld() { return Reflect.construct(HTMLElement, [], new.target); }
  HelloWorld.prototype = Object.create(HTMLElement.prototype);
  HelloWorld.prototype.constructor = HelloWorld;
  Object.setPrototypeOf(HelloWorld, HTMLElement);
  HelloWorld.observedAttributes = ['still', 'speed', 'at'];

  HelloWorld.prototype.connectedCallback = function () {
    var self = this;
    if (!this.shadowRoot) {
      var root = this.attachShadow({ mode: 'open' });
      var style = document.createElement('style');
      style.textContent =
        ':host { display: inline-block; text-align: center; vertical-align: middle; }' +
        ':host([hidden]) { display: none; }' +
        'pre { margin: 0 auto; width: max-content; text-align: left; user-select: none; -webkit-user-select: none;' +
        '      font: 12px/1 ui-monospace, Menlo, Consolas, monospace; letter-spacing: 0; color: inherit; }' +
        'slot { display: block; margin-top: 0.5em; }';
      this._pre = document.createElement('pre');
      this._pre.setAttribute('part', 'world');
      this._pre.setAttribute('role', 'img');
      this._pre.setAttribute('aria-label', 'a small world, drawn in punctuation, turning');
      root.appendChild(style);
      root.appendChild(this._pre);
      root.appendChild(document.createElement('slot'));
      this._spin = this.hasAttribute('at') ? parseFloat(this.getAttribute('at')) || 0 : Math.random() * 6.28;
    }
    this._seen = true;
    if (window.IntersectionObserver) {
      this._eye = new IntersectionObserver(function (es) {
        self._seen = es[es.length - 1].isIntersecting;
        self._go();
      });
      this._eye.observe(this);
    }
    this._wake = function () { self._go(); };
    document.addEventListener('visibilitychange', this._wake);
    this._draw();
    this._go();
  };

  HelloWorld.prototype.disconnectedCallback = function () {
    this._halt();
    if (this._eye) { this._eye.disconnect(); this._eye = null; }
    document.removeEventListener('visibilitychange', this._wake);
  };

  HelloWorld.prototype.attributeChangedCallback = function (name, was, is) {
    if (!this._pre) return;
    if (name === 'at' && is !== null) { this._spin = parseFloat(is) || 0; this._draw(); }
    this._go();
  };

  HelloWorld.prototype._draw = function () { this._pre.textContent = picture(this._spin); };

  HelloWorld.prototype._halt = function () {
    if (this._timer) { clearInterval(this._timer); this._timer = 0; }
  };

  HelloWorld.prototype._go = function () {
    var self = this, speed = this.hasAttribute('speed') ? parseFloat(this.getAttribute('speed')) : 1;
    if (isNaN(speed)) speed = 1;
    var turning = this.isConnected && this._seen && !document.hidden && !quiet.matches &&
                  !this.hasAttribute('still') && speed !== 0;
    if (!turning) { this._halt(); return; }
    this._step = RATE * speed * 2;
    if (this._timer) return;
    // Twenty-five pictures a second would be wasted on something this size. It gets about fifteen.
    this._timer = setInterval(function () {
      self._spin += self._step;
      self._draw();
    }, 66);
  };

  // For anyone who wants the picture and not the element: one frame, as text, facing the way they say.
  HelloWorld.picture = picture;

  customElements.define('hello-world', HelloWorld);
})();
