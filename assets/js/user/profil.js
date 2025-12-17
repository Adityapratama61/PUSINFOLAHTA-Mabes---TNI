function previewImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    document.getElementById('previewFoto').src = e.target.result;
                }
                reader.readAsDataURL(input.files[0]);
            }
        }

function enableEdit() {
            document.getElementById('profileForm').classList.remove('form-readonly');
            document.querySelectorAll('#profileForm input, #profileForm select, #profileForm textarea').forEach(el => {
                if(el.name !== 'csrf_token') { el.removeAttribute('readonly'); el.removeAttribute('disabled'); }
            });
            document.getElementById('actionButtons').style.display = 'block';
            document.querySelector('.btn-edit-custom').style.display = 'none';
            
            if(typeof filterKorp === "function") filterKorp();
        }

        const korpByMatra = {'1': ['A1', 'B1', 'C1', 'D1', 'E1', 'F1', 'G1', 'H1', 'K1', 'M1', 'N1', 'P1', 'Q1', 'R1', 'X1', 'Y1', 'Z1', 'A3'], '2': ['12', '22', '32', '42', '52', '62', '72', '82'], '3': ['13', '23', '33', '43', '53', '63', '73', '83', '93', 'A3'], '0': []};
        const matraSelect = document.getElementById('matra');
        const korpSelect = document.getElementById('korp');
        const allKorpOptions = Array.from(korpSelect.options);
        
        function filterKorp() {
            const selectedMatra = matraSelect.value;
            const currentKorp = korpSelect.value;
            const isReadOnly = document.getElementById('profileForm').classList.contains('form-readonly');
            const pangkatSelect = document.querySelector('select[name="pangkat"]');

            korpSelect.innerHTML = '<option value="">-- Pilih Korp --</option>';
            
            if (selectedMatra === '0') { 
                korpSelect.disabled = true; 
                korpSelect.value = ''; 
                if(pangkatSelect) { pangkatSelect.disabled = true; pangkatSelect.value = ''; }
            } 
            else if (selectedMatra && korpByMatra[selectedMatra]) {
                korpSelect.disabled = isReadOnly;
                if(pangkatSelect) { pangkatSelect.disabled = isReadOnly; }
                allKorpOptions.forEach(option => { if (option.value && korpByMatra[selectedMatra].includes(option.value)) { const newOption = option.cloneNode(true); if (option.value === currentKorp) newOption.selected = true; korpSelect.appendChild(newOption); }});
            } else {
                korpSelect.disabled = isReadOnly;
                if(pangkatSelect) { pangkatSelect.disabled = isReadOnly; }
                allKorpOptions.forEach(option => { if (option.value) { const newOption = option.cloneNode(true); if (option.value === currentKorp) newOption.selected = true; korpSelect.appendChild(newOption); }});
            }
        }
        if (matraSelect) { matraSelect.addEventListener('change', filterKorp); window.addEventListener('DOMContentLoaded', filterKorp); }

        document.getElementById('profileForm').addEventListener('submit', function(e) {
    const nikInput = document.querySelector('input[name="nik"]');
    if (!nikInput) return;

    const nik = nikInput.value.trim();

    // Jika NIK diisi, wajib tepat 16 angka
    if (nik !== '') {
        if (!/^\d{16}$/.test(nik)) {
            alert('NIK harus terdiri dari tepat 16 angka!');
            nikInput.focus();
            e.preventDefault(); // hentikan submit
        }
    }
});