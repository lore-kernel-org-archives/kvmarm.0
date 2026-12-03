Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298785;
	b=cyptdhauXyDCSES1Jk2hR4HITFD1ryttnqYEXnOP+Dm0a8GcvzwsIz+TZJr1SJcjv+he
	 zUq9eBfYASBFL460vcEEZvMTQZm6D45TtVWwj6wQH2UQ3Kwo5lHpBtiy6b555/eXEGNJK
	 iBgWf2bRkHVWvsiu2gkefoQc1A41Hj1l5k0dprFaENWr4pvRVswpJWODdEmHzgdzklwE3
	 Hi0JA2Msrnx26o+bVj8fNDgKtB/pi3+RfkMkfkYopct4LmsN7w14PlyjzYCuGkrLM+D3x
	 iE8ed2uBl7AG43W3CPE2eNefWPtgNw4BDVe/a0kJEh6DwJIhaUjG4NHcntTXrHtLgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=IQUp38thzI9skykLtOCYbitjyH/z5Zlq/HGD1/oDy9s=;
	b=JEbDpTmrtsaLStrpNtYeRbj/1zRhVyXW+/ktJp5vwlrwFakv0V6JDHOOmJAplDxFQ/wM
	 Om1HuWEhG926LutI0tP8n4ztO7pJgldgQusz5qSgMffhQOoAV/9hHF694RU57liGlBUc8
	 ePOrOh2DlCwefRrv3va3vbLfuh4oq7neQyFmJDcQUrk4RLKcn5W72S5Hh5fCMLbPHojK5
	 H5Bjr0CgIBRTxlYOfowNgClUdtuNjEyCH6DRbfnszWFlXfFSEXScf6N9fmNIf6liNlxW/
	 VkL84akuL3ViksLLeNSeK93ed4zRCixjUSfDmkk1nS/sPtCkBw6WA9jBRVvfuzSGVDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=atS0KO4g;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841F7606A334
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841F7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=atS0KO4g
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso115572185e9.0
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298783; x=1796903583; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQUp38thzI9skykLtOCYbitjyH/z5Zlq/HGD1/oDy9s=;
        b=atS0KO4g5n0NOBKx0cEBA0o6hQYKuG0zAXx/g6fOvMU8vhqfUlXD1cP8cdys/etEmV
         JmEuoB+jOG8FDHHz1yVRd6IAzWA6JIE0eeRG7CSATQxpmA2K1pf0k7oZMIGgX71a8GPf
         kEjpnD6rC5+29EVhM5FqS+LPu9OqW2VC55u3T1TTQQkkUH11RHJ71dtgib4/y/r4IyJA
         EK7oL/FNli05TWU5upBq91nOWrpProPQ0xnubxzFzhCYUakqwPFLDTRLzF4Qt8IP4qmY
         i/M1ZODgWFmSo1cgA67Piqh1AuhuEZt5mKIuZhpnDHItNLJ4ciKPmvZSiEcJvBAdtdvk
         ZPHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298783; x=1796903583;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQUp38thzI9skykLtOCYbitjyH/z5Zlq/HGD1/oDy9s=;
        b=ycyPyrjKfmMCrq4k+P69I7FGLneeq4lcRFJZJhQIlxHXbFHrJrmAa+HVOo/N/4ghes
         jcEukJSv50KUmq1bBkGkPZinYtDtJiJdiF3FSw3wGyCvY0lrdWxhBoXjop7biLgSbdrK
         OnvV45KsRJAsgEP8zNl3NN4IZga6IMvzRzl0Qe5Fhy8bJY8KjLfqStOURKydRHcaTnuo
         X0fo8DuZQmbxNiyKD9AP7eux8TkJ1RTCTfZPtde9DasZ+vIy/IZK1sw0QTt1Sf6dmzBr
         mkarKGMZJ0KMeJ9Zin5Lriw9ooBCjU5PqZ9Vyw1P/JvpjmL6g2xGTaxp4AyaHcgqw6NO
         bMeg==
X-Forwarded-Encrypted: i=1; AL+hErHFDhdmHnWcA+SDTspltkGLnm9B7aTe+IzaASptY+dCJ9u56sP8EsKUNYGAxrkCbOlQnmj/JiU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8SDOrKXMOWQIrpOboXkvOxKMnA5lqv++jfSj0wAktluIUiqUd0
	R5msjfp6PjfMzEpW1LoKu5vG8U5kNcLLOhiSpxiSeSfrz4DfJukl971nzHGbGguwSYIwnindgM+
	/XZ7ZUXxJRrvf/YiTwpbFFA==
X-Received: from wmbgx14.prod.google.com ([2002:a05:600c:858e:b0:4bb:52ec:7054])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr983862845e9.31.1796298782524;
 Thu, 03 Dec 2026 03:53:02 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:04 +0000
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
Message-ID: <20261203115209.1690207-20-vdonnefort@google.com>
Subject: [PATCH v6 19/24] KVM: arm64: Return VM handle from host_stage2_decode_gfn_meta()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for allowing the split of annotated host stage-2 blocks,
move the VM handle lookup outside of host_stage2_decode_gfn_meta() and
instead, return the raw pkvm_handle_t.

No functional change intended.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index cc1579fac6b7..d94e1d94d995 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -678,10 +678,8 @@ static u64 host_stage2_encode_gfn_meta(struct pkvm_hyp_vm *vm, u64 gfn)
 	       FIELD_PREP(KVM_HOST_PTE_OWNER_GUEST_GFN_MASK, gfn);
 }
 
-static int host_stage2_decode_gfn_meta(kvm_pte_t pte, struct pkvm_hyp_vm **vm,
-				       u64 *gfn)
+static int host_stage2_decode_gfn_meta(kvm_pte_t pte, pkvm_handle_t *handle, u64 *gfn)
 {
-	pkvm_handle_t handle;
 	u64 meta;
 
 	if (WARN_ON(kvm_pte_valid(pte)))
@@ -696,13 +694,7 @@ static int host_stage2_decode_gfn_meta(kvm_pte_t pte, struct pkvm_hyp_vm **vm,
 		return -EPERM;
 
 	meta = FIELD_GET(KVM_HOST_DONATION_PTE_EXTRA_MASK, pte);
-	handle = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_HANDLE_MASK, meta);
-	*vm = get_vm_by_handle(handle);
-	if (!*vm) {
-		/* We probably raced with teardown; try again */
-		return -EAGAIN;
-	}
-
+	*handle = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_HANDLE_MASK, meta);
 	*gfn = FIELD_GET(KVM_HOST_PTE_OWNER_GUEST_GFN_MASK, meta);
 	return 0;
 }
@@ -1357,6 +1349,7 @@ static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_h
 				      u64 *gfn)
 {
 	enum pkvm_page_state state;
+	pkvm_handle_t handle;
 	kvm_pte_t pte;
 	s8 level;
 	int ret;
@@ -1385,10 +1378,16 @@ static int host_stage2_get_guest_info(phys_addr_t phys, u64 *size, struct pkvm_h
 	if (level < KVM_PGTABLE_LAST_LEVEL - 1)
 		return -E2BIG;
 
-	ret = host_stage2_decode_gfn_meta(pte, vm, gfn);
+	ret = host_stage2_decode_gfn_meta(pte, &handle, gfn);
 	if (ret)
 		return ret;
 
+	*vm = get_vm_by_handle(handle);
+	if (!*vm) {
+		/* We probably raced with teardown; try again */
+		return -EAGAIN;
+	}
+
 	*size = kvm_granule_size(level);
 
 	return 0;
-- 
2.56.1.911.g883d8bcb20-goog

