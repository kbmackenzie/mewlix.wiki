**Q:** *"What is an esoteric programming language? Is this language intended for real use?"*

**A:** An [esoteric programming language](https://en.wikipedia.org/wiki/Esoteric_programming_language) is a programming language created for artistic/comedic purposes and/or otherwise not intended for real use in productation. Esoteric programming languages are typically not designed with usability in mind. Mewlix is one such case: It's a joke language themed around cats. You *can* use Mewlix for hobby projects, however, such as small games—that's **primarily** what it has been designed it for.

----

**Q:** *"Can I use Mewlix for my own project?"*

**A:** Absolutely! I'd be flattered if you did. Please let me know if you do, I'd genuinely love to see it!

----

**Q:** *"I'm having issues running my Mewlix project locally using the `file:///` scheme!"*

**A:** [This is for security reasons](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS/Errors/CORSRequestNotHttp#loading_a_local_file). Most modern browsers heavily limit what you can do using the `file:///` scheme. If you want to run a project locally, use the `mewlix run` command; this will run your project in a simple HTTP server. You can read the [documentation for Mewlix's command-line interface](https://github.com/kbmackenzie/mewlix/wiki/CLI) to learn more.

----

**Q:** *"Can I use Mewlix with Node.js?"*

**A:** Mewlix's base library was primarily designed for use in the browser, and all Mewlix templates are only usable in the browser. While you *could* theoretically force it to run in Node by writing some glue code yourself, I wouldn't advise it. Sorry!
