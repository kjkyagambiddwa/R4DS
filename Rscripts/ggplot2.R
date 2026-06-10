# Loading the tidyverse package
library(tidyverse)

#loading the mpg dataset
mpg

#Knowing about the dataset
?mpg

#Creating an empty graph
ggplot(data = mpg)

#Plotting the displ against hwy by adding a layer of the geometric object and an aesthetic mappings layer
ggplot(data = mpg)+
  geom_point(mapping = aes(x = displ, y = hwy))
#Cars with bigger engines i.e higher displ, have lower fuel efficiency i.e lower hwy

#plotting hwy against cyl
ggplot(data = mpg)+
  geom_point(mapping = aes (x=cyl, y=hwy))
#There is also a negative relationship

#Trying out a scatter of class vs drv
ggplot(data=mpg)+
  geom_point(mapping=aes(x=drv, y=class))
#This yields a senseless representation due to the categorical nature of the variables at hand


#adding more ideas to the plot like changing how the points look via the aesthetics
ggplot(data=mpg)+
  geom_point(mapping=aes(x=displ, y=hwy, colour=class))

#mapping class to the size aesthetics
ggplot(data=mpg)+
  geom_point(mapping= aes(x=displ, y=hwy, size=class))
#This is not advised

#using the alpha aesthetics that control the transparency
ggplot(data=mpg)+
  geom_point(mapping=aes(x=displ,y=hwy,alpha=class))
#This is not advised

#using the shape aesthetics
ggplot(data=mpg)+
  geom_point(mapping=aes(x=displ, y=hwy, shape=class))
#Apparently this aesthetics only uses 6 shapes at a time hence SUV was not plotted

#Manually setting the aesthetic properties of the geom manually
ggplot(data=mpg)+
  geom_point(mapping=aes(x=displ, y=hwy),
             colour = "blue",
             shape = "triangle")

#You can choose the shape in the following ranges, (0-14) for hollow, (15-18) filled by colour, (21-24) have a boarder of color and are filled with fill
ggplot(data=mpg)+
  geom_point(mapping =aes(x=displ, y=hwy),
             colour = "red",
             shape = 7)

#For reproducibility of the first line of code creating the plot area(frst layer)
P <- ggplot(data=mpg)

#Trying out the fill aesthetic that works with shapes 21 - 25 according to "?geom_point"
P+
  geom_point(mapping =aes(x=displ, y=hwy),
             colour = "red",
             shape = 7,
             fill="darkgreen")

P+
  geom_point(mapping =aes(x=displ, y=hwy),
             colour = "red",
             shape = 23,
             fill="blue")
#It surely doesn't work for those shapes outside of the stipulated brackets


#Note that the attributes are outside the aes function
P+
  geom_point(
    mapping=(aes(x=displ,y=hwy, colour="blue"))
  )
#This fails since the attributes withing the aes() function work with attributes and not manual assignment

#How the aesthetics behave for categorical vs continuous variables
P+
  geom_point(
    mapping=(aes(x=displ,y=hwy, colour=class))
  )
#This gives distinct categories as per the categorical values

P+
  geom_point(
    mapping=(aes(x=displ,y=hwy, colour=displ))
  )
#This gives a color hue

P+
  geom_point(
    mapping=(aes(x=displ,y=hwy, colour=cty))
  )
#Same as previous

P+
  geom_point(
    mapping=(aes(x=displ,y=hwy, colour=fl))
  )
#As the previous categorical variable but split by fuel type


#Trying out the same variable to different aesthetics
P+
  geom_point(
    mapping=aes(x=displ, y=hwy, color=class, shape=class)
  )
#It actually applies both aesthetics putting in mind that shape takes upto 6 different types


#Using stroke to increase width of the boarders from shapes 21-25
P+
  geom_point(mapping =aes(x=displ, y=hwy),
             colour = "red",
             shape = 21,
             fill="green",
             stroke=2
             )
#Trying to map the aesthetics to something other than a variable name
P+
  geom_point(mapping =aes(x=displ, y=hwy, colour=displ<5))
#This has returned a boolean of TRUE or FALSE

#Trying it out for hwy > 40
P+
  geom_point(mapping =aes(x=displ, y=hwy, colour=hwy>40))


#Faceting a plot based on a categorical variable
P+
  geom_point(mapping =aes(x=displ, y=hwy))+
  facet_wrap(~class, nrow = 2)


