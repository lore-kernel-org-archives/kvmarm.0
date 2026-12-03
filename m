Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298781;
	b=yhemv8Gn47wQKW1OxC/Mih2GXT9e+AUfUEDjnnDfm4OfYY6vvbSDUJppXZYFW4uyI2zn
	 VAq4nckppXQX3ritxSNFqF0R6BiktPJMRlrZtoEpMezBPk67uDgp3D35HHM8nKJ8Q10YM
	 W2XT+vlJFdLS+l55+ize7JBjlBgn500cRg93rlR9Ru6tTaUT9Ve+Q+MzOXVFTaKqA84CQ
	 iNtnMkBvFs+oDHgVW+nn/uBxUXWPPLK8PGxJz6tjdNIa8u01//p03pQlhkuic0P2xWPSO
	 HWfencK/aQj8nNdBycNhz47mI2/3/co8/WmHCOUYLyChAWODDKJ3Rec2AOsenWYZbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RTGSGk55LgWxrw594h+7/qTz0QJBdizxj8PuDdryV2U=;
	b=aCP4THyIfZnlx23M30uWamCcf++CKWTaY704rIwMp93f1Qu8cdYaiO4zcPY/BHhfUWpT
	 8bhrJ0fr6aFo+9uxQn7L1M7wZzgsffS9qKJqjx02H/jyJj5SlK7gj1Eq7Fe2zZvntAwqS
	 zdtKnw1SYxORUCNCSa0JbQJtnJ5zJ0Ftmu7YacafpLq/HifKcJ3zBz70d/c++gMqhfTX0
	 8AZ7/7V3qhfK9PZ1nBFnx2jeIC2O/zmSzQQAyiSR25YnTRdmpvGZzXwxAowvmC59Swuh5
	 TJ8BBMTL26W8l0u5vjTZ55tiYo7L0D4RJNunKFUCoRH9srIMn7n62pPcHmr7bnWvkkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lKrbKySv;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FACD606A32F
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FACD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lKrbKySv
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b763d2c2cdso12334885a12.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298780; x=1796903580; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTGSGk55LgWxrw594h+7/qTz0QJBdizxj8PuDdryV2U=;
        b=lKrbKySvHhad3GveU+brSTqEZpoVUKoNScZS2I4spxRpSFtUrIbvj+Oc9IR1VkUMr3
         9qWvH2giaCIO7SBedJ5bibhap8m3BMNHBS14bb6FzuJKOIzTnep/aLCaYuJbd0EGOLck
         iSZtz5ihsDQvHfFElprFaTwtg3WVfLLDtkl7lSjUjp/xXFbLHQeXznkZ2S2yA8NE3Cdq
         cegSmYb2hzoLAAJ296Ls9MykQfyVoxdWsBQSeSeU08SsF6cODpqFIbeLdQwCHRt/s8+2
         80rcDoydSiX0VYWwAUBLGThi5CfEqVIbWI/RYINvonkK/Ba2aFY3l5EOkXq1P0QrabLy
         CMYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298780; x=1796903580;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTGSGk55LgWxrw594h+7/qTz0QJBdizxj8PuDdryV2U=;
        b=RQ19XKQm023qgXdQy0E7lFfXqabolUSEuDOIpWeUFBRyTUh2g+JgfG0wCBm8LKNKyy
         Ih3dCuIAEnYT5w607zg5g0nVpc5pMgbeLWkJe9H7+1mYM4JoTwFfYBnCqzwBYZFVeFiV
         Q7yZus+79hMbN86wMNSW0eK9JA8Sw3NUtURp8Qi04v1zYquhKYRZGFcWjkox4XhPcH0d
         kmCd6vfrLbfUt/JkCX/TB20YitJSk7atQHK3lD1Di4SeqYU45nqnHruGoLWdXXHky/2h
         GPUmMvLx1gVZHXLEGqqnCoAha9or/gEgRJcFl6LzARfI4e+juQcmkjJ9wFQ6VAgJ3bDR
         bCMg==
X-Forwarded-Encrypted: i=1; AL+hErEaj2Gmo7SreZL7xyrAGCPDmCKrNvkPMDH5FNq4Bd/nXb8tk3SUQJcrHPVwB19cw1Q2gLByfaM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9TBxdrYydjsj0vsKL3QtyOWMAiW2szz/Lcj3xkfFLAspzleEIK
	BJKZmx6JBaYV24o/VlR71fhMfFRmy8HTxG698BoCBau3bYEeTpL9rU6YAcZ197RQw3o2ZJme0qJ
	HvlzSRyf41W/vh5RWneH1Eg==
X-Received: from edc2-n2.prod.google.com ([2002:a05:6402:4602:20b0:6bc:9f00:5e0c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1cc7:b0:6bc:9242:fa71 with SMTP id 4fb4d7f45d1cf-6bc9242ff56mr1299698a12.43.1796298779622;
 Thu, 03 Dec 2026 03:52:59 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:01 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-17-vdonnefort@google.com>
Subject: [PATCH v6 16/24] KVM: arm64: Warn on pKVM guest stage-2 block collapse
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When pKVM is enabled, the host relies on a pkvm_mapping tree that
mirrors the actual hypervisor-owned stage-2. The hypervisor is not
allowed to silently split blocks or collapse page-tables. This should be
treated as a bug.

Therefore, WARN on guest stage-2 page-table collapse which would
otherwise be fatal anyway.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index a22d3cef7df0..90651bc5efe5 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -226,6 +226,12 @@ static void guest_s2_put_page(void *addr)
 	hyp_put_page(&current_vm->pool, addr);
 }
 
+static void guest_s2_free_unlinked_table(void *addr, s8 level)
+{
+	/* We should never collapse guest stage-2 tables into blocks */
+	WARN_ON(1);
+}
+
 static void __apply_guest_page(void *va, size_t size,
 			       void (*func)(void *addr, size_t size))
 {
@@ -294,6 +300,7 @@ int kvm_guest_prepare_stage2(struct pkvm_hyp_vm *vm, void *pgd)
 		.put_page		= guest_s2_put_page,
 		.dcache_clean_inval_poc	= clean_dcache_guest_page,
 		.icache_inval_pou	= invalidate_icache_guest_page,
+		.free_unlinked_table	= guest_s2_free_unlinked_table,
 	};
 
 	guest_lock_component(vm);
-- 
2.56.1.911.g883d8bcb20-goog

