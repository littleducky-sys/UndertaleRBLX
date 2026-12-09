# UndertaleRBLX | Common Errors

This is a list of error codes you may see while using the plugin.

## Error Code -o1

The plugin will not let you have more then one "game type" already set, if your seeing this error it means you are trying to open a new "game type" while you have one already set, to fix this click 'unmount files', Beware this is a risky button and running it means that your "game type" no longer has protection. ONLY USE THIS IF YOU ARE TRYING TO RESET YOUR FULL GAME WITHOUT MAKING A NEW PLACE.

## Error Code -i1

your device wasn't able to reach the COMMIT servers, this may be due to laggy internet, no internet, or api.github.com is blocked on your router, or github is down.

## Error Code -i2

The files you sent were over 100MB in size or you selected the items wrong (it should be all files and folders in the folder you downloaded not just the folder) or you didn't upload any files at all.

## Error Code RS1

The template you send in must be a table.

## Error Code RS2

Once you use the:

```lua
module:createData() 
```

method once, it will lock it's self to prevent possible coding mistakes, as this function should only be used one time, to create your data.

## Error Code D1

This error means you have never ran the:

```lua
module:createData() 
```

method before, to fix this, call that function in a server script with the data you would like the user to have.
