Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240991;
	b=1OHkq4y0okzlHbo10KdXdQbH0vpfILnIDJv9o60i2KTrJGewBJYXUKschZLcMpLyT+au
	 Cez1yX71I44BkUoab8KP7aifzuEI6HgKs4KuYPkU23VUYdObAosvNtgiB09DS4i+Y5lAN
	 7HVdm+S26Z+XO3z3/BssR9cxWjW/kukMOqzY1v1OLLo9IYiPK5kknNelTw9sDezXAKWj+
	 6ECM+vnwiiiEcoLtKefzKTZZ6SCuYGwMksctUCBaP6CbgyjhIo3Ys/ijbTrXU2MNR24r9
	 Crl5W13NuO0EXMWNMj+32Q5xDUKO0qu+ZIwzGvCE1I9w17c/PtND2YA79ZlMmkvWRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240991;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=paD3FUxf/oX9OijmLpig6jr5zvh4SuKT5qNf8ciA82A=;
	b=dSNnQI4cdCDCYtvy2SdzOYh23XBj8P2T0MOvMdSDdmD1AzL4/MvD+980h5B1R9sg5X9C
	 tmC1s1DPIxhE5yU6OwFZ1bv4GC/OwkhApCZFkwzobp0q+DJmOObgjBdC83o1jyQtoBe8S
	 Vg8B1LLj1ctYfSaRUITxjppHjO3ze7yr9M3DYba4n8Ql1J5LmRsJbyqTCwcD0U/6jtnWx
	 4HXshy5esHF2SV1gALLjs/2lygZ/hPNv6aoW/kmKK9ABpiWumOvG0hO3nNRg4ASPk8gU+
	 9ist3vnQNx4ewPMqvVvMPlLTlQciRlY66uBnBDrdX2oB4ayzonPB85vFpkX2wjs2QaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lnhYdHOd;
	arc=none smtp.remote-ip=95.215.58.22
Received: from mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98805606A33B
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 09:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98805606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lnhYdHOd
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ySt4Txsq7zQxaetgL+PJzwj8DuhCsJIhtmLSff7rqzg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240988; v=1; x=1797845788;
 b=lnhYdHOdOFZV/LmprGYusYCICB1MnIy6CJWSDgxa4soSrZdVkwIhbQy1r/C8CYkx1yXSqRxn
 BA3jPBMG+D/IODEnGDIrtvhLgTeZle4vW4hpR8TEt/38MYQsQ9lWTW935pVD9AMRSyFgyH1RinW
 0PzOLXQx/NkTJivx2JFYqfL4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9b57b580d3362d60;
	Mon, 14 Dec 2026 09:36:27 +0000
X-Mizu-Trace-ID: 9b57b580d3362d60
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 02/18] KVM: selftests: Allow arm64 tests to create protected VMs
Date: Mon, 14 Dec 2026 09:36:08 +0000
Message-ID: <20261214093625.3652669-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093625.3652669-1-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The selftest library rejects any VM type an arm64 test sets in
vm_shape.type, so a test can't create a protected VM.

Accept KVM_VM_TYPE_ARM_PROTECTED, and add the IPA size to it as for any
other VM.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Reviewed-by: Joey Gouly <joey.gouly@arm.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/lib/kvm_util.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/kvm_util.c b/tools/testing/selftests/kvm/lib/kvm_util.c
index d42e201eba763..96c1e70dba3d3 100644
--- a/tools/testing/selftests/kvm/lib/kvm_util.c
+++ b/tools/testing/selftests/kvm/lib/kvm_util.c
@@ -400,9 +400,10 @@ struct kvm_vm *____vm_create(struct vm_shape shape)
 	}
 
 #ifdef __aarch64__
-	TEST_ASSERT(!vm->type, "ARM doesn't support test-provided types");
+	TEST_ASSERT(!(vm->type & ~KVM_VM_TYPE_ARM_PROTECTED),
+		    "ARM supports only KVM_VM_TYPE_ARM_PROTECTED as a test-provided type");
 	if (vm->pa_bits != 40)
-		vm->type = KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
+		vm->type |= KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
 #endif
 
 	vm_open(vm);
-- 
2.47.3

