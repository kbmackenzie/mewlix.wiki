# FAQ

----
**Q:** *"What is an esoteric programming language? Is this language intended for real use?"*

**A:** An [esoteric programming language](https://en.wikipedia.org/wiki/Esoteric_programming_language) is a programming language created for artistic/comedic purposes and/or otherwise not intended for mainstream use. Esoteric programming languages are typically not designed with usability in mind. Mewlix is one such case: It's a joke language themed around cats. You *can* use Mewlix for hobby projects, such as small games—that's **primarily** what I designed it for!—but I would advise against using it for any serious real-world applications.

----
**Q:** *"Can I use Mewlix for my own project?"*

**A:** Absolutely! I'd be flattered if you did. Please let me know if you do, I'd genuinely love to see it!

----
**Q:** *"I'm having issues running my Mewlix project locally using the `file:///` scheme!"*

**A:** [This is for security reasons](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS/Errors/CORSRequestNotHttp#loading_a_local_file). Most modern browsers heavily limit what you can do using the `file:///` scheme. Mewlix's frontend templates use code that cannot run under the `file:///` scheme. If you want to run a project locally, use the `mewlix run` command from the command-line; this will run your project safely in a simple HTTP server. For a guide on how to use Mewlix's command-line interface, [click here](todo).