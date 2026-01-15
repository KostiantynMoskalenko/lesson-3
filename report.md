\## Comparation of Docker Images



\## Fat Image

* Size: 2.73 GB
* Number of layers: 20
* Extra tools: All Python build dependencies, apt packages, and cache remain



\## Slim Image

* Size: 1.04 GB
* Number of layers: 15
* Extra tools: Only runtime dependencies; build tools excluded



\## Both images work correctly with inference on TorchScript model. But slim image has smaller size.



Further optimization

Python libraries constitute the bulk of the image size. Thus, size could be further reduced by removing all unnecessary components from libraries, such as cuda support, tests, and all other components that are not necessary for cpu-based inference.

