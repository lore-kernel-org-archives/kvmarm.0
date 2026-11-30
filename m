Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077010;
	b=UswbNMhMLzSiVmF+jUQooJc6MrpvUyO69lBjOVAXtZviSIQYC0b5bf4JqidwSFlUZKTb
	 uMH4CEiu8H9LTGsDoLt99Gx83dDyDZ+A1s4anL4Lu0PA7oS92tPKtkkbjea58eEx93AES
	 pFpKhHVVjnrJW4/y85iaZzO6V8RrBMQh9LdfR8iWal4JnTpn0sSpc0GogHIHdFvtZ1Eo8
	 lcsmDbJweTSggK9uG+jJxiDigxXG8nAbhzHycK1h2XSaApvLyKkhwt2OkI0TUTRPXHIGj
	 1CvE/jSvCwXghbqfcvlsb/G8X1Dhm4noRn6Al0++ZmigXpKIdsCxREopxTiq6pmP/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
	b=g3k0nas2SFXpKSB9tmnsDNMaHWJtUiHWEuEjsBH2B+BefJBwEW0YsTbia0l0J8+oy2WF
	 xime6QINgcSvLBnOKhGCWbDDsnKubbN8EHK97l9duI1/1f333ZPD/9B8cGjwdiI/dMdqn
	 zg0wiCX12hVOf0Ul7whDvFgdhIvZrfyENV8ibsjUAMynOnpsMXT+lgiwlcrv7i7ptYvLD
	 2Phs8Nm/EMOiTH5pjpfo7Ba6hjiLxTh3AWQDiw6DzkchA2yj1TA2kVRjJh0uXISyRboGh
	 7y3qpKk+3xtP6s+dwOLNA2pP1hC2ixrAZLnyWvI2b0l0PJAp15CfznPo973dljYtQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aashishsharma.net;
	spf=pass smtp.mailfrom=aashishsharma.net;
	dkim=pass header.d=aashishsharma.net header.i=@aashishsharma.net header.a=rsa-sha256 header.s=google header.b="hP/jkCQQ";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2F3606A325
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 22:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aashishsharma.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aashishsharma.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aashishsharma.net header.i=@aashishsharma.net header.a=rsa-sha256 header.s=google header.b=hP/jkCQQ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso10527828eec.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 14:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aashishsharma.net; s=google; t=1796077008; x=1796681808; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
        b=hP/jkCQQjkHzZY9Qv+VEkWoGQ+pX4xllpt8Jp3VhAhPQsjsDItk3XkpUijECsbFuSN
         f2HiKBK3oA34gwq6Lokl3JqEZ0xu8wSAgIM0ZYURK7aiXHNDKjmmEOprk0IaomeZQKcJ
         KrMDWSyQRVHu3Ni2yvrtIN3sa/CGJTcXZvNzV2XpXlw4X+zYuP/3Nj09mTr1KJa5IOy9
         2FPfoBcH4C96vY1B3GsNGC8mfdoKWGx7qKFRn2eCAxrUozwJ4b6zHz33Mx/QLA53GxAz
         D6/cgLGSNcNASJK1A8ZwY0gmH8f3bbBNnPiI1T0ukySD87n0/yGR7iG5WOCEQs9dozxb
         HRVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077008; x=1796681808;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qMJn7f4GNKXxy9p7DkUy6uRMfy150kv3I57ycUgeeU=;
        b=K6qumxJIo1MtFQbbzaGMER71vENRAy3sJ6GNa+8PYPf6yWdTeqi9jihWaMRKTHaYlo
         sLzm2OajaHjwF9MZ5xP4IhotvZolrD9FY+IIzNwq8vKWEXkte71EMjd+e+7HMyLUATAK
         1qb/1nhjeV5FBi6vPQYo2DtoTP4X7EeM46MKs0biFLZfz06MFJsj/elNPGBTaOEBYiBM
         /IMrF3gwYPg3xuChGAoWB3GAkVY4Kao9X930vBy/G7WQbCAQCIHhoJG6UyJQjLOc4VpR
         E6TA/h46RVArtYZ+11bGoOyPuESum2PIHGWeAkpzU+z6F7mfErnXWlV00+rRYf1kuCNK
         +KlQ==
X-Forwarded-Encrypted: i=1; AL+hErEyTpkpKUdpxiURtYBk5BzbM49onIx1Z1xRfgGKkGf8LXY0rwJeFWU5/jnwJJ234MH0KwgDtJ8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8xhpwkpeSaxZuXSCkgcoI0vH6cCagf0fr6atF1WrX3Qew1RcQT
	iDKCmwOT0TETu8T+4dAVSgitK4r3CXoT8564nZ7f/mWOFZZYrwqwB95LW3ubJb+wBTg=
X-Gm-Gg: AZFdTZdX8mMu3Yhsp7lDHKpWyTkRkuKmck447qEmB1fTl8AEEnyC00uA9e3y1rHXDc0
	UiVcLbg0adbNEOskHqHfqhFxmv8XsIqVdrb3LFUeXLRu1wydgs6zSGlu5pHTZMBt4UtnLqohlE9
	HyUyfDFwUmDHeeoRLGT6WEnnSxpZTrlf5/WdEpmmXV2ocNB2+GFZvmsrnTninrfKSHw5gFxxgsy
	xD0X3bilFh4MxJ5SdIAzP96GXig19BO6UIOXNDQts37o4P23UY9T8heqVfBke0iaARK/snmC3Oq
	RUuXt5twFPOMaMTx2kIXrJjeelKPwySY2wfHgb0j/FJ+OSAZZp893lxdynK1vQNBziVRSEeTMCK
	6dxroo0DhQalspvZrP6OZy2R1O65izBDJbRMIQvlMz5b5YhEXNoj57BVy23hGQfOFuHi4NtPRR5
	yMZe1i2BeVDgTVGwMl3d4UJNlaBl4mGSva9mFEORMkMpMSgSxVr2VUNVIh3ChUMXM+qxHgzE2zK
	IPdCUmV65fV7RO+pk7u485MnyIjOQDqbV+KVrcAVWBXZqHhabcpdlGuTmVs7FYantCBv1uFEFWG
	N8Wm3ka3KVhAzpY58AO4vwnMB+VVZ1yJbDk6F/lLqNkdlTwGIUCUVxkaiKjn3EaE5HaKXJzHdcF
	/Gyrg483dZbIjZZhrJA==
X-Received: by 2002:a05:7301:c089:b0:372:14fb:2573 with SMTP id 5a478bee46e88-3856fd5bf76mr33988410eec.20.1796077008177;
        Mon, 30 Nov 2026 14:16:48 -0800 (PST)
Received: from shraash.sjc.corp.google.com ([2a00:79e0:2ebe:8:f95b:a166:96e2:f1d2])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm115404203eec.24.2026.11.30.14.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:16:47 -0800 (PST)
From: Aashish Sharma <aashish@aashishsharma.net>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ricardo Koller <ricarkol@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	Gavin Shan <gshan@redhat.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aashish Sharma <aashish@aashishsharma.net>,
	stable@vger.kernel.org
Subject: [PATCH v2] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 30 Nov 2026 14:16:38 -0800
Message-ID: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
callback, which can run concurrently from __mmu_notifier_release() and
mmu_notifier_unregister() when the last mm and KVM fd references are
dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
kvm_mmu_free_memory_cache() without locking, which is not thread-safe
and can double-free split_page_cache.

Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
(where split_page_cache is still empty). Keep freeing both the stage-2
PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
mmu_notifier_unregister() completes and all VM references are gone (see
commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
kvm_arch_destroy_vm()")).

Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
Cc: <stable@vger.kernel.org> # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
Cc: <stable@vger.kernel.org> # 6.6.x
Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>
---
Changes in v2:
- Remove kvm_uninit_stage2_mmu() completely (including its prototype in
  kvm_mmu.h) and inline its remaining callers, as suggested by Wei-Lin
  Chang.
- Drop the inaccurate claim in the commit message that VM ioctls can
  race with ->release() (pointed out by Wei-Lin Chang).
- Link to v1: https://lore.kernel.org/all/20261124224959.685002-1-aashish@aashishsharma.net/

 arch/arm64/include/asm/kvm_mmu.h | 1 -
 arch/arm64/kvm/arm.c             | 5 +++--
 arch/arm64/kvm/mmu.c             | 6 ------
 arch/arm64/kvm/nested.c          | 2 +-
 4 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..69de28228c7f 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -189,7 +189,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b81202..9dfa1a81e5c2 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -303,7 +303,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -354,7 +354,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..8610c9d091c1 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1117,12 +1117,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
-void kvm_uninit_stage2_mmu(struct kvm *kvm)
-{
-	kvm_free_stage2_pgd(&kvm->arch.mmu);
-	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
-}
-
 static void stage2_unmap_memslot(struct kvm *kvm,
 				 struct kvm_memory_slot *memslot)
 {
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28..2440ad9fed87 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1472,7 +1472,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.911.g883d8bcb20-goog

