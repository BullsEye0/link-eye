# Link Eye

Link Eye checks a link before you click it. Where does a short link really go, and which
security headers does the site at the end send back?

```
 _     _       _      _____
| |   (_)_ __ | | __ | ____|   _  ___
| |   | | '_ \| |/ / |  _|| | | |/ _ \
| |___| | | | |   <  | |__| |_| |  __/
|_____|_|_| |_|_|\_\ |_____\__, |\___|
                           |___/
```

A bit.ly or a tinyurl hides where it sends you. You only find out after the click, and by
then your browser is already there. Link Eye follows the link for you with `curl`, one
redirect after the other, and prints the address it ends up on.

You build this tool yourself, line by line, in the Bash Scripting chapter of
The Hacking Book. This is the finished script, so you can hold it next to yours and find
a line you missed.

## Features

- Show this machine: your username and the name of the machine.
- Where does a link go: follows each redirect and prints the address at the end. A link
  that answers with a page of its own, without a redirect, gets a line of its own.
- Check a link's headers: follows the link first, then reads the headers where it ends up
  and checks six of them. Green is present, red is missing.
- No link, a link that does not answer, or a key that is not on the menu: Link Eye tells
  you, and the menu comes back.

The six headers:

```
Strict-Transport-Security
Content-Security-Policy
X-Frame-Options
X-Content-Type-Options
Referrer-Policy
Permissions-Policy
```

## Install

Link Eye is one bash script. It needs `curl` and `figlet`, and Kali comes with both.

```
git clone https://github.com/BullsEye0/link-eye.git
cd link-eye
chmod +x link-eye.sh
./link-eye.sh
```

Get command not found for figlet? Then it is missing on your machine:

```
sudo apt install figlet
```

## How to use Link Eye

```
[+] 1. Show this machine
[+] 2. Where does a link go
[+] 3. Check a link's headers
[x] q. Quit
```

Type the number of a job and press Enter. Choices 2 and 3 ask for the link. After each
answer the menu comes back, until you press `q`.

![Link Eye, a full round](images/link-eye-run.png)

Choice 1 shows the machine, choice 2 follows a tinyurl to GitHub, choice 3 follows it again
and reads GitHub's headers, and `q` ends the loop.

## The book

Link Eye comes from The Hacking Book: Think Like a Hacker. An Eye-Opening, Hands-On Guide to
Ethical Hacking and Penetration Testing, by Jolanda de Koff.

<a href="https://link.amazon/B0eAVADTC"><img src="images/the-hacking-book.jpg" alt="The Hacking Book by Jolanda de Koff" width="260"></a>

Get the book on Amazon: [link.amazon/B0eAVADTC](https://link.amazon/B0eAVADTC)
(Paid Link)

## Author

Jolanda de Koff | Bulls Eye

- Website: [HackingPassion.com](https://hackingpassion.com)
- GitHub: [BullsEye0](https://github.com/BullsEye0)
- Newsletter: [hackingpassion.com/newsletter](https://hackingpassion.com/newsletter/)

## License

Link Eye is released under the GNU General Public License v3.0. Use it, change it, share it,
and keep it open: passing it on means handing over the source and the same license with it.
See the LICENSE file for the full text.

## 💻 Support this project

If you find this tool useful, consider supporting my work:  
[❤️ Sponsor BullsEye](https://github.com/sponsors/BullsEye0)

Get the full hands-on course:  
**[Ethical Hacking Complete Course – Zero to Expert](https://www.udemy.com/course/ethical-hacking-complete-course-zero-to-expert/?couponCode=DECEMBER2026)**

(supports me directly as your instructor!)

Professional penetration testing. Zero to Expert.  
✅ Kali Linux + Parrot OS  
✅ Real-world hacking scenarios  
✅ All major tools & techniques  
✅ Beginner-friendly  

HACKING IS NOT A HOBBY, BUT A WAY OF LIFE 🎯

***

## Donate

I have developed Link Eye because I am passionate about this.
Donations are one of the many ways to support what I do.

[Donate](https://hackingpassion.com/donate/)

[![Donate](https://img.shields.io/badge/Donate-PayPal-green.svg)](https://www.paypal.com/cgi-bin/webscr?cmd=_s-xclick&hosted_button_id=R96YN2PUS8V8W)
