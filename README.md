# Math Assignment Setup Script
## Description
A script for generating the folder structure and LaTex documents for a homework assignment. I find it helpful for my math and comp sci assignments.

## Setup
Add script to a folder on your ```PATH```. Make sure it's executable.

## Example Use:

```
>> matg generate "math123assignment1" -n 3
```

Creates a folder under the name math123assignment1 with the following content:

```
math123assignment1
    |
    |__Q1
    |   |
    |   |__ math123assignment1q1.tex
    |
    |__Q2
    |   |
    |   |__ math123assignment1q2.tex
    |
    |__Q3
        |
        |__ math123assignment1q3.tex
```

Use ```matg help``` or ```matg -h``` to see additional options.
