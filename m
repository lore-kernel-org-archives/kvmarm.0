Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298789;
	b=0I7EHZQyQ9eL6pyxmLLgzJowHT10WE1jsDs4luSeFY2cHlgRzuwF1b9yvuGqAUWC8oz5
	 pGNghrpCnEyzE5rw92z1PIRP+hZhVJk/4eRrVaXalh9uoAl9Rf1IRAEKweJEZ76x+sFV0
	 Ljm8tdfXoXNaTVm90ISpvDmDEE2e5lygFSaFEZ3VP2wZwrUZVP6YnXfTQFpBDH5NzQVjo
	 A/DSS58B/AGa0RvkHwAit0POEcAyPD62DSy0fpSC1z+XZ0ywFA9M/uUtbTeLc2TjUhMw2
	 VfjzzEUwXpgI3PIdWBlgbmCZkQp/WDToGdgB6R9aKj9MDSWmDOe51O0iVfnNC48pcWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d5lLZ92Gr0uQiL+nqhjrIBMtlmfer3YjYTC+Mpr8ndI=;
	b=DBoVPkv80CRKOYmp38eU0Sp6e3RAoPscme2aD41PewlL7eFWcV+i98QBCR5iWDiCnFTg
	 YPx7RprI6yCwJBRE7WeUC3d9aghCtC1HTh7/vZgg49dm2thOhKMMsdkg7yFNLeskkbjg2
	 90qpo6K6MUsIzeHW89jMKfabAlZEJ14ul6RcWpJRtU5xRItPZxMt7n+LVei1l+ZjKtKxH
	 NA9ctiVfLhpfdtXeGy8+dzKmMuQU+4XECG2q9JnUO1bgVTzV+kNmBMnVjwwCKroAndiwi
	 deJAG+liSL5UPO+0AA7XdHuDGAq/XX4H/+A/F7px3iHJbyfpgA9hNce03ZTaJfbFOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQmD6vkb;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ED0606A332
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77ED0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQmD6vkb
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a4654add56so98785325e9.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298787; x=1796903587; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d5lLZ92Gr0uQiL+nqhjrIBMtlmfer3YjYTC+Mpr8ndI=;
        b=dQmD6vkbvNVuwTyyXH2tffWG4KjLnBl0WzlET4KigurZ365MVASj5w0PcEKNn2W9wJ
         GoF3xm1QINoR8Kv4NfQ/tm8NhVcNJ+zG/SsGH3sESJFPIVvn0lx6OmCKVBbS5Urhdprx
         NUtIcjx1wmEIAFlQt37bzRBlsQrrGTl8aqYKN7ZhYF0r/cCkRuDaEQ3vc2uq0SGgsFKe
         UySg9ZWxsxH1RHeG3hNjLRAJAMceOz6tWsTNzZVxAMkdAUwFHxEvgjdcwI4RX42QOeK5
         2StVNLGrLc8lNCDAqpmDu6zBT2ni7DaZvy9m9o9KxAWKybjvkzQ+XLzqE3QHuJgSfKnv
         /pYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298787; x=1796903587;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d5lLZ92Gr0uQiL+nqhjrIBMtlmfer3YjYTC+Mpr8ndI=;
        b=BvURyQWVsDIpESM8oSpw9MBiUvFSuaHXUyh3I1L+wuHsYfDyIfbSdXl2YPhw5OQllf
         fZDo+647XYOkkRvHG4YezQ/DArpHB1Uurjq8ZQeK8OAkEDU+6ypP+9yujLKC2X/Ta3X0
         4Ja2LqXV7uKlDw04Cq8/TnUHBOJYFSwrzuOPi6VJpNM8MAl50lrejtZ1t9EeUeQtoC7t
         bAsuh02ISKHfB0wcfCqTM0OULXBiyspk5kn7Db7TFuGUqwGiZRGLrAzB5LH4xkibAGeY
         H7/HQwoYVn12WyjN7LNkM9O20lIwub9QhqMYjbUihKDHjLXUA6/DZNIXmPkKN8Q4GOSD
         Dclg==
X-Forwarded-Encrypted: i=1; AL+hErGEPcr8xo6xCb7k5kirdTgD006JC8SBdlWJbuzkeAMJ4AdZCXndcWn3DFFZgmljF91t5l5B8dw=@lists.linux.dev
X-Gm-Message-State: APuU4Z9sESGX3biea5R5h3r6qW24yQPcyceQJ05+I8E2ZuumaKGmbmYj
	CZguLGEfWo63uVfIblly61FKPRdKT7bTv7ZgqXMw2pgUuCfjaci9sNReujyoAbC0G37ngf9amCE
	ZY0j7tKHQlc/M7AKufoJk1w==
X-Received: from wmxt3-n1.prod.google.com ([2002:a05:600d:8643:10b0:4a1:810f:3937])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr883362595e9.25.1796298786919;
 Thu, 03 Dec 2026 03:53:06 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:08 +0000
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
Message-ID: <20261203115209.1690207-24-vdonnefort@google.com>
Subject: [PATCH v6 23/24] KVM: arm64: Raise PKVM_HYP_REQ_SPLIT on guest to
 host sharing
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Pages shared by the guest with the host are annotated into the guest
stage-2. If the shared page is backed by a huge mapping, we need to
split it first.

Raise a PKVM_HYP_REQ_SPLIT for the host on the guest HVC MEM_SHARE, if a
block exists (-E2BIG) and replay the HVC (by rewinding the ELR).

As the guest HVC MEM_SHARE is single-page only, MEM_UNSHARE is ensured
to find a PTE-level mapping and does not need to request a split.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/pkvm.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index d92f4da1c180..b563100588b6 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -1169,16 +1169,34 @@ static u64 __pkvm_memshare_page_req(struct kvm_vcpu *vcpu, u64 ipa)
 	return ARM_EXCEPTION_TRAP;
 }
 
+static u64 pkvm_request_split(struct pkvm_hyp_vcpu *hyp_vcpu, u64 gfn, u64 nr_pages)
+{
+	struct pkvm_hyp_req *req = &hyp_vcpu->host_vcpu->arch.pkvm_hyp_req;
+	u64 elr;
+
+	req->type = PKVM_HYP_REQ_SPLIT;
+	req->split.gfn = ALIGN_DOWN(gfn, PMD_SIZE / PAGE_SIZE);
+	req->split.nr_pages = ALIGN(gfn + nr_pages, PMD_SIZE / PAGE_SIZE) - req->split.gfn;
+
+	/* Rewind the ELR so we return to the HVC once the block is split */
+	elr = read_sysreg(elr_el2);
+	elr -= 4;
+	write_sysreg(elr, elr_el2);
+
+	return ARM_EXCEPTION_PKVM_HYP_REQ;
+}
+
 static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 {
 	struct pkvm_hyp_vcpu *hyp_vcpu;
 	u64 ipa = smccc_get_arg1(vcpu);
+	u64 gfn = hyp_phys_to_pfn(ipa);
 
 	if (!PAGE_ALIGNED(ipa))
 		goto out_guest;
 
 	hyp_vcpu = container_of(vcpu, struct pkvm_hyp_vcpu, vcpu);
-	switch (__pkvm_guest_share_host(hyp_vcpu, hyp_phys_to_pfn(ipa), 1)) {
+	switch (__pkvm_guest_share_host(hyp_vcpu, gfn, 1)) {
 	case 0:
 		ret[0] = SMCCC_RET_SUCCESS;
 		goto out_guest;
@@ -1189,6 +1207,9 @@ static bool pkvm_memshare_call(u64 *ret, struct kvm_vcpu *vcpu, u64 *exit_code)
 		 */
 		*exit_code = __pkvm_memshare_page_req(vcpu, ipa);
 		goto out_host;
+	case -E2BIG:
+		*exit_code = pkvm_request_split(hyp_vcpu, gfn, 1);
+		goto out_host;
 	}
 
 out_guest:
-- 
2.56.1.911.g883d8bcb20-goog

