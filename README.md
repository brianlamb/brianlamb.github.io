# brianlamb.github.io

Personal site and blog, built by GitHub Pages (Jekyll) on every push to `main`.

## Writing a post

1. Open <https://brianlamb.github.io/admin/>.
2. Choose **Sign In Using Access Token** and paste your token (see below). The browser remembers it.
3. Create or edit a post. The preview pane updates as you type.
4. Turn on **Published** and save. The post is live after the Pages build, usually within a few minutes.

With **Published** off, a post stays off the site, but its file is still visible in this public repo.

## Creating the token

Create a [fine-grained token](https://github.com/settings/personal-access-tokens/new?name=Site+editor&contents=write):

- **Repository access:** only `brianlamb.github.io`
- **Permissions:** Contents, read and write
- **Expiration:** set one, and replace the token when it runs out

Treat it like a password: anyone holding it can change this site. If a device is lost, revoke it in
[GitHub settings](https://github.com/settings/personal-access-tokens).
