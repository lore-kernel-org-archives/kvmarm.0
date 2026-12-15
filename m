Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336028;
	b=D/WcYUSXZWGY4yJ75VZ89bkLdJdtqJBF95ilyDQJ3+X4CK9jlYh77X+DE9UZT63k6kE7
	 xSQDGTiI2KN6Ypa6wtqVBXXjEndB3w0KveoEsKtxF8FdyFF66MXUvsBeX9JOgU2oPw1xE
	 /7iJoHu5jVYtj/dJamJ/I5UQ6OWZfXqeWaTOPFRiV8pht/LcIixBmaPhoaxBmxCnrwYQV
	 Qtf7REG7sesRIkkKMshY7zgxPhiyDYuySBdAqvGI3A+WPaAAS+8yAhRonfSsE7UqQPaV4
	 fndl202h1YfmcaGVIJcBlyhPOw3NZZfUPSFsnz6CVbdr+KDEVMba9wuxrviHcLj3XVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
	b=jrNqz/vSrMaiLMNzUzDqMyJgwokUGYJ2zwDdqFRIBgQ0JhoisYrKiO9/KGiD1LfD4oQi
	 oV7MdXRpPDpFkHQTuccW6zJYkuiBkMEbqE40MJPbk64P2zrRl93+tpETATdDVf9eOMGx/
	 myI2mdHIL1xQrDtq5uZ4caj0KWtCnmg9Z2DeLEOCI0OvdA9kCEsFIF/TkWEHJ6gpiPqao
	 0wfqy26gCpGElRBSuYtG9tGvMbiYBgTraxtvI1xPGnF7p6wTEWCLnJ7Y+bknBlXKrp/Rc
	 DzhAdKGFsSeRc0R3OXMO5pEHALPwySwpK5czANWOOEEs17FGq/6w5RC/cP4Lx8AW20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HG34kX6w;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E73606A321
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E73606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HG34kX6w
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a9be758734so433565f8f.1
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 04:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336026; x=1797940826; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
        b=HG34kX6w99qWJyT0fNvYn2GdWj40/LZOx8kWR7zBUt0dt5+iD0vJ3l0SjDVsGdIk8V
         913yj0OmPAYzxswi9m24rK7h4aZDqV/alg7pKkB7hfo7DusCPFCgKz2+/yRRlDACpmXq
         8VV1Trij2CJJtFjMz+PgeNJE/lONJLjgBP0LdB8+0XqbtLZmR20Ku5z7ah7/G8nNHTzP
         b5G+f8sFnKANth+lpuiQ5ItQRl3MWuG2W6ykyvIha51sKci+ku9EjQSKnxdoRICY7LgA
         UBnccq6XNrxKrB9S3yVkXaEkM3ETdYeMPxkvuBYGDS/+a5Gz+s49yE8t/L7EEa+5+b/c
         TMaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336026; x=1797940826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEFB1QQrOlfFInMm0mqfjNklZVuiktSO+ny5Uw1Eoog=;
        b=IL//FlszFTV0Oc+NoGY0XK/8M57NdDgp2aC9gCyAGKNyOdo6fDYwAJKdzFsb6RvWbQ
         RCsdcQ8SG8StCg5yVvW6UpvUWVSVP7MCL93Dz/oi2aS9w9GE+ZLW4cNK0A5HiE6pB9nd
         L6GDim0L2azvcKlYhOkqxGoVn1WG7AtzWumoWLkHGTmN+cq2mxgPbTJkUon1pfsne2H1
         RvEORztAeUu8g2WGZJfjfLl2EKSdl8MNjieZ2Fv/OY3ipMyCWI2JL3Esp/cU/8bkWtRI
         kIi/V42GzdLqj85PBKzASI0P8iV68hvu7+krQK5ICVMRlm8iCaQupW+y2VEkJJVAWntn
         DsCQ==
X-Forwarded-Encrypted: i=1; AL+hErEekR46AhRAHFIGcixqRl7RE82v8cHIeyjNREzl0xlNqgRTnG+ajT96/6pnLjnBk/nffu/VpW0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEH25m3p3RWymt1W/4W3AXsnvJeInQkHU0E5RL+r2TitUZcixOm
	TAzaLhj/YCnaH8bz+s1dV1iquv0KOfp5J158/3TnYVCkzjxcYiyPZoFmqWuLhotcz20=
X-Gm-Gg: AZFdTZeWoeZwZbNA1PK6QQnNbcQUr8/+siE2zQ8afwGbK2wnjRJH3qNc1XbBpHbLFcC
	tFMGSBKFTtrXYrsWmUtzWhg2I1vhQq7KiOHz9lSFc6rDbKyQG1bJSMS3OxUe7+r4DJu+m9wOxjL
	PO7BMxZhkWR0ZEIfak2kMU7ZIAClI5FdOMO6rSeGv/TtPFiLSoG+jpuXGncc2s/9ucv+/M+3GXC
	1NhHg3PnSyk2XB13nsBrGN5GiG1eOBKH0ksDOpQPNoDvWMFFNmhO9VObkIWljbLQmY6ZIMn488a
	R8tYws8kqJEfo62C1FUjcvC57QmOg8GUZB4V/mq8AfMjLJdJ7IvnSf7Y6WGjpRVmzdR/knm6h4B
	/ptHdT1D3jFuBq0jmqB93ud0gquostYfgEVcVmd+9pZlZNagF3qsKphffjQF0QYiqy7oPnALCSs
	GUveWhtWShMfrK0lTWWmJnsqhyb4RloblpQ9+gHV/lXvqYGMzRd3rKoES3CVXSoKkrJYNfBC7AG
	b6l4m4wNxute6P7dI7C63cw2v0szds34WUJI+sBbbdnWBi4bZkk3siu8fMxJUpyvqco4si5iTKI
	dsEXoi4UcLIXITMPNggrLBitpzkTMbKH7CVneybs5antyUWcoWXJe4rFnejNBxQ=
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e924c51b39mr3517666f8f.9.1797336026269;
        Tue, 15 Dec 2026 04:00:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29684esm3439111f8f.56.2026.12.15.04.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:25 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 15 Dec 2026 15:00:14 +0300
Subject: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
In-Reply-To: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

There is a race condition between a stage-2 TLBI from the guest
hypervisor and a shadow stage-2 fault.  How these faults are supposed to
work is that when we do an unmap we increment ->mmu_invalidate_seq,
then on the fault side we try to fault some memory in, take the
kvm->mmu_lock and check if the ->mmu_invalidate_seq is the same as when
we started.

This code had two bugs.  First, on the unmap side, KVM wasn't
incrementing ->mmu_invalidate_seq when it unmaps the shadow stage-2 for a
guest hypervisor's TLBI.  To fix that, do the increment in
kvm_stage2_unmap_range().

Then on the fault side, the snapshot of ->mmu_invalidate_seq needs to
happen earlier.  It should be before the call to kvm_walk_nested_s2()
because the walk reads the guest hypervisor's stage-2.  Move the snapshot
earlier to kvm_handle_guest_abort() or __pre_fault_s2() and save it in
the kvm_s2_fault_desc struct.

The fault change affects normal KVM, but it's safe to do the snapshot
earlier.  At worst, we do another retry.  The only thing we have to
consider is the performance implications.  In normal usage it shouldn't
make a difference.  I also benchmarked it on QEMU with about 2300 MMU
notifier invalidations per second on another memslot, and faults were
5% slower.

Fixes: fd276e71d1e7 ("KVM: arm64: nv: Handle shadow stage 2 page faults")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/mmu.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 099b9d04a217..9b593788c26e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -406,6 +406,13 @@ void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	WARN_ON(size & ~PAGE_MASK);
 
+	/*
+	 * A parallel shadow stage-2 fault may have walked the guest
+	 * hypervisor's stage-2 before it was changed: make it retry.
+	 */
+	if (kvm_is_nested_s2_mmu(kvm, mmu))
+		kvm->mmu_invalidate_seq++;
+
 	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
 }
 
@@ -1457,6 +1464,7 @@ struct kvm_s2_fault_desc {
 	unsigned long		hva;
 	unsigned long		esr;
 	struct kvm_s2_mmu	*mmu;
+	unsigned long		mmu_seq;
 };
 
 struct kvm_s2_fault_vma_info {
@@ -1776,9 +1784,7 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 
 	VM_WARN_ON_ONCE(write_fault && exec_fault);
 
-	s2vi.mmu_seq = kvm->mmu_invalidate_seq;
-	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
-	smp_rmb();
+	s2vi.mmu_seq = s2fd->mmu_seq;
 
 	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, canonical_gfn, &s2vi.pfn, NULL);
 	if (ret) {
@@ -1993,7 +1999,6 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 				     struct kvm_s2_fault_vma_info *s2vi)
 {
 	struct vm_area_struct *vma;
-	struct kvm *kvm = s2fd->vcpu->kvm;
 
 	mmap_read_lock(current->mm);
 	vma = vma_lookup(current->mm, s2fd->hva);
@@ -2018,15 +2023,7 @@ static int kvm_s2_fault_get_vma_info(const struct kvm_s2_fault_desc *s2fd,
 
 	s2vi->is_vma_cacheable = kvm_vma_is_cacheable(vma);
 
-	/*
-	 * Read mmu_invalidate_seq so that KVM can detect if the results of
-	 * vma_lookup() or __kvm_faultin_pfn() become stale prior to
-	 * acquiring kvm->mmu_lock.
-	 *
-	 * Rely on mmap_read_unlock() for an implicit smp_rmb(), which pairs
-	 * with the smp_wmb() in kvm_mmu_invalidate_end().
-	 */
-	s2vi->mmu_seq = kvm->mmu_invalidate_seq;
+	s2vi->mmu_seq = s2fd->mmu_seq;
 	mmap_read_unlock(current->mm);
 
 	return 0;
@@ -2418,6 +2415,7 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
 int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 {
 	struct kvm_s2_trans nested_trans, *nested = NULL;
+	unsigned long mmu_seq;
 	unsigned long esr = kvm_vcpu_get_esr(vcpu);
 	struct kvm_s2_mmu *mmu = vcpu->arch.hw_mmu;
 	struct kvm *kvm = vcpu->kvm;
@@ -2474,6 +2472,15 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 
 	idx = srcu_read_lock(&kvm->srcu);
 
+	/*
+	 * Snapshot mmu_invalidate_seq so that KVM can detect if anything it
+	 * looks up from here on becomes stale before it takes kvm->mmu_lock:
+	 * the guest hypervisor's stage-2, vma_lookup() and the pfn.
+	 */
+	mmu_seq = kvm->mmu_invalidate_seq;
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
 	/*
 	 * We may have faulted on a shadow stage 2 page table if we are
 	 * running a nested guest.  In this case, we have to resolve the L2
@@ -2578,6 +2585,7 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 		.hva		= hva,
 		.esr		= esr,
 		.mmu		= mmu,
+		.mmu_seq	= mmu_seq,
 	};
 
 	ret = kvm->arch.vm_s2_ops->vm_mem_abort(&s2fd);
@@ -3038,10 +3046,14 @@ static long __pre_fault_s2(struct kvm_s2_mmu *mmu, struct kvm_vcpu *vcpu,
 		.hva		= hva,
 		.esr		= PRE_FAULT_ESR(level),
 		.mmu		= mmu,
+		.mmu_seq	= vcpu->kvm->mmu_invalidate_seq,
 	};
 	struct kvm_s2_fault_result result = {};
 	long ret;
 
+	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
+	smp_rmb();
+
 	if (kvm_is_error_hva(hva))
 		return -EFAULT;
 

-- 
2.53.0

