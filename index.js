// Script de teste: confirma a versão do Node e que o TensorFlow.js carregou
import * as tf from '@tensorflow/tfjs-node';

console.log('Versão do Node:', process.version); // esperado: v22.x
console.log('Backend do TensorFlow:', tf.getBackend()); // esperado: tensorflow

const tensor = tf.tensor([1, 2, 3, 4]);
tensor.square().print(); // esperado: [1, 4, 9, 16]
