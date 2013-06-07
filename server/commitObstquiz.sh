#!/bin/bash

scp -r ./ProObstquiz/bin/* obstrep.2ldev.com:/var/lib/tomcat7/webapps/obstquiz/WEB-INF/classes/
scp ./ProObstquiz/src/*.jsp obstrep.2ldev.com:/var/lib/tomcat7/webapps/obstquiz/
