import hashlib
import json
import os

class Security:
    _obj = None

    def __new__(cls):
        if cls._obj is None:
            cls._obj = super(Security, cls).__new__(cls)
        return cls._obj
    
    def __init__(self):
        self.hash_file = 'hashes.json'
        self.hashes = {}
        ...

    def to_md5(self, filepath):
        hasher = hashlib.md5()
        with open(filepath, 'rb') as f:
            for item in iter(lambda: f.read(4096), b""):
                hasher.update(item)
        return hasher.hexdigest()
    
    
    def load_hashes(self):
        for i in os.listdir():
            if i.endswith('.txt') and os.path.isfile(i):
                hash_value = self.to_md5(i)
                print(f'File: {i}, MD5: {hash_value}')
        self.to_json()
        
    def to_json(self):
        with open(self.hash_file, 'w') as f:
            json.dump(self.hashes, f, indent=2)

    def check_integrity(self):
        for f, saved_hash in self.hashes.items():
            if not os.path.isfile(f):
                print(f'File {f} is not found!')
            else:
                current_hash = self.to_md5(f)
                if current_hash != saved_hash:
                    print(f'File {f} has been modified!')
                else:
                    print(f'File {f} is intact.')


checker = Security()
checker2 = Security()

print(id(checker), id(checker2))