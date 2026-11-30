Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054260;
	b=UWTq+LWa6TtSiy8Y8IewipXd1b+plJ1leqLIl4SSq/ikxcTlEpaXG+KZvvcYMr15nKF5
	 FF9CQyGOS5HVsiI+eXBEHz4yU+E7XlyD8WRgOhUk3EODP0nmIfRSoIiCUtEPbDHBR4qaj
	 oFZjuiGnNZ7dhHHtdSNtDC7YP8mrAqiJroSTsdEUQF+8fhDVqzZhOE5dTxq9/Is2xeWjv
	 w7xlxJK62I7tYbJ7KNrbbfDX1ArDpJFISXa0vXfNRE82tMBLTaZOD51As2iGERiFpRb7s
	 95z2QpJEXhshSx+fBS0mNxDIED4OQLTJpjYZYcojcCJBolDJ1lMODdac1M2epBv2sew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uThZsJAC/XtVYMd9yGBT1L1nrEQLlJHFLyYKajU5XmY=;
	b=VqVWGQy4+HVvarQ/7XDLi0kJRaEuyz7Wczj8opB8ZnOVnmlMJEivIHXyXvogRudPc1WB
	 k0sTingMa1KfFrWIcAGQ0VKZjXTXUvRJWB2GlPBI2CPU0dXFoH0X4eOFfLLGtkh89XXXV
	 INlOL72J2/MVSVBc6tTIBU5tioXjmb+2W3e4+2zZMIiSL8OK6DdInPXSL4+4xP0mh2PcD
	 ZEFcMY2iPzi0Q5krmDpd8s6xZcmDpzg8Hn0ydnm65nl1fHv9ZRcDpfkDjs+F/8E+dMEsG
	 cmGpoN2EiL7utcmFZf9xcha23BBeetkYBVY8uz3RdmzRCO/XyJi1l+/CJzlWOO3L0hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VzOgUBay;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B637606A320
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B637606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VzOgUBay
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso2663748f8f.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054259; x=1796659059; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uThZsJAC/XtVYMd9yGBT1L1nrEQLlJHFLyYKajU5XmY=;
        b=VzOgUBay5TFBNK+NHgKddI+KA4E/2ODmvFJ95SbfCQT7YocmuLP/CxRmApM0nDP9ty
         sec49rDtTZVsfppasMsu344swNptFAN5JyvfXA1oLQ+MywRaX8RAzAnIs9D/4T5XK8ns
         4l/7AzhOyxD2vPYXNuHh9jjOV/KSIsOmOkq+8i12CWuNLAmuh3kQJagyl3bKjnaEYK3k
         7Y5TtDm8M7aiO8SEhNYLyNMu43lRgPQU1IYDJTV51h6ctBgbKrGuQHuV1mxfDq2xu52L
         iQsTcwldnlNYvoiy7yHkHvk8YZhpXvjbrM8mnhntVRx8IijUGBgIR2AiL7iywbEkgan4
         qKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054259; x=1796659059;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uThZsJAC/XtVYMd9yGBT1L1nrEQLlJHFLyYKajU5XmY=;
        b=YJdI8uYlrFKv1lFfk0vJFmUsAfWYU6NHVlMbhR8CzzN7JbdrPb6c5MBdQ9pC39c2cQ
         bHUvs5cozxeSvAIFjQr1fqFpbLLcDbwWKGugi2eDUmX86x9XKP8cGdBNDwJS5fnONvhl
         jQupvLwZJF0F6LzMh894omGlfszVqAQxioSnlCWsgxd3jZC6ycM06mmIiLR38IWi7OqQ
         2FGOa8ph+3MGrAwHfF6dZHWmq73/uL7DXG0MuDM0V5XNT7BAzeTmaJU8B+bOiwgMjMy5
         Mo3JIhNdUCgMBjGatGk6/rSaWnMTkNaktmKlwUwQQ6phXZnvBiHxyfbq0KFRs5LcOO4n
         6/ug==
X-Forwarded-Encrypted: i=1; AL+hErG0o2nzIPKLdh9dHaG2u/RO/Zgx1ClNGF3FxvgsTdSTWCiAr3BaGwVuz8sOswacsEm9x+kLjmk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+CYkn5MwzhNgDm+oLRQZC61IBXlgf1Yvj12l9yORPzRtb4cwLu
	+i3JgrWffZpDlx/sVcR/HvT+SI+W1whnKX9Cc9gIOXkBWCxsSo257NjHzo/tdCqXkTPSfDUB74A
	qEA2X8kYB7JZgM+reGM0RhQ==
X-Received: from wrrn17.prod.google.com ([2002:adf:fe11:0:b0:48d:f237:177])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:4841:0:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4abb395664fmr47209146f8f.35.1796054258473;
 Mon, 30 Nov 2026 07:57:38 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:55 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-12-vdonnefort@google.com>
Subject: [PATCH v5 11/25] KVM: arm64: Add a range to __pkvm_guest_share_host()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for supporting stage-2 huge mappings for protected VMs,
add a nr_pages argument to __pkvm_guest_share_host(). This range
supports only two values: 1 or PMD_SIZE / PAGE_SIZE (that is 512 on a
4K-pages system).

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/include/nvhe/mem_protect.h |  2 +-
 arch/arm64/kvm/hyp/nvhe/mem_protect.c         | 24 ++++++++++++-------
 arch/arm64/kvm/hyp/nvhe/pkvm.c                |  2 +-
 3 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/nvhe/mem_protect.h b/arch/arm64/kvm/hyp/include/nvhe/mem_protect.h
index b05b0bcc3f2d..6741c9ecb879 100644
--- a/arch/arm64/kvm/hyp/include/nvhe/mem_protect.h
+++ b/arch/arm64/kvm/hyp/include/nvhe/mem_protect.h
@@ -32,7 +32,7 @@ enum pkvm_component_id {
 
 int __pkvm_prot_finalize(void);
 int __pkvm_host_share_hyp(u64 pfn, u64 nr_pages);
-int __pkvm_guest_share_host(struct pkvm_hyp_vcpu *vcpu, u64 gfn);
+int __pkvm_guest_share_host(struct pkvm_hyp_vcpu *vcpu, u64 gfn, u64 nr_pages);
 int __pkvm_guest_unshare_host(struct pkvm_hyp_vcpu *vcpu, u64 gfn);
 int __pkvm_host_unshare_hyp(u64 pfn, u64 nr_pages);
 int __pkvm_host_donate_hyp(u64 pfn, u64 nr_pages);
diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 12bec74eeade..4aa00aa09526 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -1034,31 +1034,37 @@ int __pkvm_host_share_hyp(u64 pfn, u64 nr_pages)
 	return ret;
 }
 
-int __pkvm_guest_share_host(struct pkvm_hyp_vcpu *vcpu, u64 gfn)
+static int __guest_check_transition_size(u64 phys, u64 ipa, u64 nr_pages, u64 *size);
+
+int __pkvm_guest_share_host(struct pkvm_hyp_vcpu *vcpu, u64 gfn, u64 nr_pages)
 {
 	struct pkvm_hyp_vm *vm = pkvm_hyp_vcpu_to_hyp_vm(vcpu);
-	u64 phys, ipa = hyp_pfn_to_phys(gfn);
+	u64 size, phys, ipa = hyp_pfn_to_phys(gfn);
 	kvm_pte_t pte;
 	int ret;
 
+	ret = __guest_check_transition_size(0, ipa, nr_pages, &size);
+	if (ret)
+		return ret;
+
 	host_lock_component();
 	guest_lock_component(vm);
 
-	ret = get_valid_guest_pte(vm, ipa, PAGE_SIZE, &pte, &phys);
+	ret = get_valid_guest_pte(vm, ipa, size, &pte, &phys);
 	if (ret)
 		goto unlock;
 
 	ret = -EPERM;
 	if (pkvm_getstate(kvm_pgtable_stage2_pte_prot(pte)) != PKVM_PAGE_OWNED)
 		goto unlock;
-	if (__host_check_page_state_range(phys, PAGE_SIZE, PKVM_NOPAGE))
+	if (__host_check_page_state_range(phys, size, PKVM_NOPAGE))
 		goto unlock;
 
 	ret = 0;
-	WARN_ON(kvm_pgtable_stage2_map(&vm->pgt, ipa, PAGE_SIZE, phys,
+	WARN_ON(kvm_pgtable_stage2_map(&vm->pgt, ipa, size, phys,
 				       pkvm_mkstate(KVM_PGTABLE_PROT_RWX, PKVM_PAGE_SHARED_OWNED),
 				       &vcpu->vcpu.arch.stage2_mc, 0));
-	WARN_ON(__host_set_page_state_range(phys, PAGE_SIZE, PKVM_PAGE_SHARED_BORROWED));
+	WARN_ON(__host_set_page_state_range(phys, size, PKVM_PAGE_SHARED_BORROWED));
 unlock:
 	guest_unlock_component(vm);
 	host_unlock_component();
@@ -1941,8 +1947,8 @@ int __pkvm_ownership_selftest(u64 pfn, u64 pgtable_pfn, unsigned long pgtable_nr
 
 	selftest_state.host = PKVM_PAGE_SHARED_BORROWED;
 	selftest_state.guest[0] = PKVM_PAGE_SHARED_OWNED;
-	assert_transition_res(0,	__pkvm_guest_share_host, vcpu, gfn);
-	assert_transition_res(-EPERM,	__pkvm_guest_share_host, vcpu, gfn);
+	assert_transition_res(0,	__pkvm_guest_share_host, vcpu, gfn, 1);
+	assert_transition_res(-EPERM,	__pkvm_guest_share_host, vcpu, gfn, 1);
 	assert_transition_res(-EPERM,	__pkvm_host_donate_guest, pfn, gfn, 1, vcpu);
 	assert_transition_res(-EPERM,	__pkvm_host_donate_guest, pfn, gfn + 1, 1, vcpu);
 	assert_transition_res(-EPERM,	__pkvm_host_share_guest, pfn, gfn, 1, vcpu, prot);
@@ -1972,7 +1978,7 @@ int __pkvm_ownership_selftest(u64 pfn, u64 pgtable_pfn, unsigned long pgtable_nr
 	assert_transition_res(0,	__pkvm_host_force_reclaim_page_guest, phys);
 	assert_transition_res(-EPERM,	__pkvm_host_donate_guest, pfn, gfn, 1, vcpu);
 	assert_transition_res(-EPERM,	__pkvm_host_share_guest, pfn, gfn, 1, vcpu, prot);
-	assert_transition_res(-EHWPOISON, __pkvm_guest_share_host, vcpu, gfn);
+	assert_transition_res(-EHWPOISON, __pkvm_guest_share_host, vcpu, gfn, 1);
 	assert_transition_res(-EHWPOISON, __pkvm_guest_unshare_host, vcpu, gfn);
 
 	selftest_state.host = PKVM_NOPAGE;
diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 2a73e63e8f81..66d7493a6549 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -1178,7 +1178,7 @@ static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 		goto out_guest;
 
 	hyp_vcpu = container_of(vcpu, struct pkvm_hyp_vcpu, vcpu);
-	switch (__pkvm_guest_share_host(hyp_vcpu, hyp_phys_to_pfn(ipa))) {
+	switch (__pkvm_guest_share_host(hyp_vcpu, hyp_phys_to_pfn(ipa), 1)) {
 	case 0:
 		ret[0] = SMCCC_RET_SUCCESS;
 		goto out_guest;
-- 
2.56.1.839.g22a8290db9-goog

