Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633701;
	b=3ArFZAy8niYo13K53GxXJeuspLhDqbwN6zfF4EqFFHF9tPlbp00SM7xZEQNSt6foF1ok
	 X7DqpkYwZim7Jp+6gNEZQ6Y2Ene2OQsG5s4Q/kImXXpG/8wVMs70DxY7lQTaHyRtwNWam
	 13bAt4Nb+2ySQJRJ4ltYkOdHexPvx8BqXSDOlnh0AZ80SuVamEzbbtiVnUA5U9SH9Ef73
	 W7xHjDPDLPaMUqUHBJ8lRXs3J5g0TCMiAmcP6Mz0RMoeGWppUKudXiBU3jBXLPHQq1Oo7
	 2co+5n1g+kEk7PPYVoLgtjGhZBYSiA2MzKa5JJgi39tZAbVTq0D2H08bEtzs/87pfrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633701;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xs/7cheoHUndEhYYYmAFT6cd+ss7/3GDMjvRXXtxmjM=;
	b=dcKISrnuDN+tSORobcgEAxXJcvYtCQQRaf8pfEmOYhLL17kNlM+/4hFmL4Ot9rjq8Gme
	 tVptillFK7mM4QyELMEFXYuWT2MPNP5AbM0Ce0g9x9U6NClX/IZeL4jP01CumMfr5hCkU
	 CTJkMHiDr0jHUvl5jSp/BoRD3FDzDtU3O158MdJu0C9npfpHWag1+iXdCsHhNlbGnoPFe
	 HGjnAt8Upk2ARLHdmD9nM6IPpVrdanYa5qP9Q1K503KwapJ/VN15Zbb7NniRZqufuqZFf
	 ND2FJfvJJQ82KMPXJ3MmVJGJ/WOIGeSl4kM+HnOBFQJ0IAXnsP3jVZz8Eo4sESj3L8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FsaLHil7;
	arc=none smtp.remote-ip=91.218.175.109
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9015A606A33F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 08:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9015A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FsaLHil7
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=y2qu9GCsJIrUxdYzqp2sHqrzhWVH8eCKbU9E+0i8U0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633698; v=1; x=1797238498;
 b=FsaLHil7IQIJ2Db8bn/VjMr3ZiuiP5Xvs9OKTuClfBPjtvA3708fCkg+XypkQP5ZcOUK69no
 latEpHViF7NTHANbjRX4omsNV4ZKaAeHKGaA1j2mZhti+d85dcf4EAUDpn04zhrKNM3WpyXzbgg
 vKOzcuWj9a21uSaDhJLx/VQ0=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9bc3842a7ec2c5df;
	Mon, 07 Dec 2026 08:54:58 +0000
X-Mizu-Trace-ID: 9bc3842a7ec2c5df
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] KVM: arm64: Remove map_donated_memory_noclear()
Date: Mon,  7 Dec 2026 08:54:55 +0000
Message-ID: <20261207085456.3756860-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207085456.3756860-1-fuad.tabba@linux.dev>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

map_donated_memory_noclear() translates and donates the PGD for
__pkvm_init_vm(), its only caller. Its page-alignment test is covered
by the PGD alignment check that runs before it.

Remove it. Translate pgd_hva first, so that the alignment check tests
the translated pointer rather than cast a __kern one, and donate the
PGD from __pkvm_init_vm() itself. A failed donation now returns the
error from __pkvm_host_donate_hyp() rather than -ENOMEM.

Suggested-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 03e530e15b4a2..4d2b9b4c678a4 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -748,20 +748,6 @@ static size_t pkvm_get_hyp_vm_size(unsigned int nr_vcpus)
 		size_mul(sizeof(struct pkvm_hyp_vcpu *), nr_vcpus));
 }
 
-static void *map_donated_memory_noclear(void __kern *host_va, size_t size)
-{
-	void *va = kern_hyp_va_host(host_va);
-
-	if (!PAGE_ALIGNED(va))
-		return NULL;
-
-	if (__pkvm_host_donate_hyp(hyp_virt_to_pfn(va),
-				   PAGE_ALIGN(size) >> PAGE_SHIFT))
-		return NULL;
-
-	return va;
-}
-
 static void __unmap_donated_memory(void *va, size_t size)
 {
 	kvm_flush_dcache_to_poc(va, size);
@@ -903,7 +889,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 	size_t vm_size, pgd_size;
 	unsigned int nr_vcpus;
 	pkvm_handle_t handle;
-	void *pgd = NULL;
+	void *pgd;
 	int ret;
 
 	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
@@ -924,7 +910,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 
 	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
 	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
-	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
+	pgd = kern_hyp_va_host(pgd_hva);
+	if (!IS_ALIGNED((unsigned long)pgd, pgd_size)) {
 		ret = -EINVAL;
 		goto err_unpin_kvm;
 	}
@@ -935,10 +922,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
 		goto err_unpin_kvm;
 	}
 
-	ret = -ENOMEM;
-
-	pgd = map_donated_memory_noclear(pgd_hva, pgd_size);
-	if (!pgd)
+	ret = __pkvm_host_donate_hyp(hyp_virt_to_pfn(pgd), pgd_size >> PAGE_SHIFT);
+	if (ret)
 		goto err_free_hyp_vm;
 
 	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
-- 
2.47.3

