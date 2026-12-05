# cloudtifact plugin (moved to `cloudy`)

This is Cloudy's plugin under its old name. It is now **`cloudy`** (`cloudy@cloudy`, commands `/cloudy:publish`,
`/cloudy:comments` and `/cloudy:status`). The old name stays listed for a while so existing installs keep working,
and it gets the same updates until it is removed.

## Switch to `cloudy`

The easy way, if you have the Cloudy CLI (`npm i -g usecloudy`):

```
cloudy skill install
```

It backs up your Claude Code plugin settings, removes `cloudtifact@cloudtifact` and installs `cloudy@cloudy`.

By hand, in Claude Code:

```
/plugin uninstall cloudtifact@cloudtifact
/plugin marketplace remove cloudtifact
/plugin marketplace add Cloudtifact/plugins
/plugin install cloudy@cloudy
```

See the [`cloudy` plugin](../cloudy/README.md) for what it does and what data it sends.
