# Tim White's website

Source for <https://timwhite0.github.io/>, built with [Hugo](https://gohugo.io/) and the [Hugo Blox](https://hugoblox.com/) Academic CV template.

- `content/`: pages, publications, talks, and projects
- `config/_default/`: site settings
- `static/uploads/resume.pdf`: CV
- `public/`: the built site, a submodule pointing to [timwhite0.github.io](https://github.com/timwhite0/timwhite0.github.io)

## Setup

Requires Hugo (extended) and Go.

```sh
git clone --recurse-submodules https://github.com/timwhite0/hugo-academic.git
git -C public switch main  # run inside the cloned folder
```

## Preview

```sh
hugo server --renderToMemory
```

Without `--renderToMemory`, the preview overwrites the built site in `public/`. Stop any plain `hugo server` before publishing.

## Publish

```sh
./update.sh "Describe the change"
```

This builds the site, then commits and pushes `public/` followed by the source. It stops without publishing if it finds local preview pages in `public/`.
