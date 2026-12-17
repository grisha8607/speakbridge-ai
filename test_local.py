from app import *
class Sound:
    i=0
    def read(self,n,**kwargs):
        self.i+=1
        assert self.i<20
        return np.full(n*2,2000 if self.i<=5 else 0,dtype=np.int16).tobytes()
assert len(next(phrases(Sound(),48000,2,threading.Event())))==20800
import app
app.ask=lambda *args:('Вопрос','Answer','Ответ')
a=QApplication([])
w=Window()
w.show()
w.test.click()
for _ in range(100):
    a.processEvents()
    if w.stop is None: break
    time.sleep(.01)
assert w.fields[2].toPlainText()=='Answer' and w.test.isEnabled()
print('OK')
