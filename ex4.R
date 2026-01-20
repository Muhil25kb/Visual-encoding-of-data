
library(ggplot2)

traffic_accidents$Accident_Type <- as.factor(traffic_accidents$Accident_Type)
traffic_accidents$Severity <- as.factor(traffic_accidents$Severity)

head(traffic_accidents)


ggplot(
  traffic_accidents,
  aes(
    x = Location,                 
    y = Casualties,              
    color = Severity,            
    size = Vehicles_Involved,     
    shape = Accident_Type         
  )
) +
  geom_point(alpha = 0.8) +
  scale_size_continuous(name = "Vehicles Involved") +
  labs(
    title = "City Traffic Accident Analysis",
    subtitle = "Color = Severity | Size = Vehicles Involved | Shape = Accident Type",
    x = "Location",
    y = "Number of Casualties",
    caption = "MUHIL K B | 23BAD070"
  ) +
  theme_minimal()
