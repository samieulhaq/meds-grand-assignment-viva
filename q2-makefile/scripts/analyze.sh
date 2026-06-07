
#!/bin/bash
if [ "$1" == "pass" ]; then
    echo "pass";
    exit 0;
else
    echo "fail";
    exit 1;
fi