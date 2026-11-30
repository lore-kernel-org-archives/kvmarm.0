Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054274;
	b=sgfNnwSWAAe9bikcX4qb/56HjbzetZoQjrImtWZxzq+Qwg/NMj09IncIKhpFGnO1wA7n
	 INGDnDzbStz1Vm5p+fsT41eYuZ2oZNVjLkH8+SQ80ZTGDeLRITNceCtrsy/yC1vuj/85f
	 wIgTv0HoReT+qTrgiSJlXUyTYfO6kvKuTkojUlkzGSXwvmFNqjYvnx7gGsAL55I6IKF3A
	 ZupJYJXIoMqJVn6sxm0KGaEJURgmowGMdZjKrL7H1E9+off4QvWxcQ8SV67RE+5z+u1W7
	 +KPX8102Bqs6wf1wXHjxlJdO/0OOXic3iigxgj1YNVZcfZPI1r8TAecEU3SINxPM5IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=suJFgYvDXkkThpmL1DKj5Zby4WqCv024vj1ZgJs/1mI=;
	b=yWFcu8Kv5QPUCOxrK30VqqtcNw/HqE3lIBUKBnwjdBQROFwMIKJbxMmuQodsCb3RK/Pb
	 OOhxKr42DnVVBDVYycl9VDlbi9CZCuv/pOIHhHMFI76/6ZsKbJ16B29T5Tdj1REeE+sIe
	 1HVN7kN5AdnWKROWPBGXao6fsllTYoQf3JRlHTkZWwq8FborKh6Winwp7GNY5spfl6q40
	 YKQhSWssEuXnFzCpOPgqvjF9XBLKC88T4AGnmWJxGoXED9IfgTNPARUv6TZonWHMVsndb
	 Wtcp1NUUjf8KHYjIrj10SZzpzNwp5GUGL9APY5x9Ojv5R/X3dUPVhIR4k27hI4MJXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ITJFxsMO;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FBF606A32F
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ITJFxsMO
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-492b5408dedso2221344f8f.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054273; x=1796659073; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=suJFgYvDXkkThpmL1DKj5Zby4WqCv024vj1ZgJs/1mI=;
        b=ITJFxsMO/BNutYGkrlVm20NKA3WL4OBofpnEaeYZOPp14DSHhZfnXa+pkyi91MJvrx
         ZqZfktMcrEUknf25UrJH2fSD5Y9X3E4Lgq/6uafb1SakB4oN4ohm2qoYbZ6GT7D/+iqC
         9Seo92HVpfCR0Cen4ucUuDZdgRmjuh0eY8ntiH9UoN+99e6UInWV91cA1t+UrB5sumyJ
         Zk8lKSDtjeSGxUf4PZH1x9aNDIew2dHpOYwuLa7w1pingApCxtsc4E1nxMI36u2XeTSM
         YCkfVljAg9pAEyrcT7+EMZIt2qPZBXh6eo5I2+uOsCGFPWebS0Dz8O3Vny8y/wjHTA0x
         34bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054273; x=1796659073;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=suJFgYvDXkkThpmL1DKj5Zby4WqCv024vj1ZgJs/1mI=;
        b=IfGIzrnSmzFcZtNqNt/qbk/2VtpFKFMsl/3Afgu0tmfSXJMrKriTU5jJfZyDzwDKK2
         6tFwggFB2WQQ1AP+tJiTG9IFhqYnDBZIz+yOxKMLfTKwPPkE1eeLUObtskVghf4sV/HJ
         A/zTjs3oXReJqsqDV6ETOpd1/O9zCi4+/GDLxAKSlUv11WFg0dDt5E/ILd7f3HCGao99
         2DPH4pRqSQiZvYl/T/AyfKausSpr5IAVdqYptzUIV6Efi/RaaoQizXr9pqjnuCkD1xCT
         6utWyU7NTiFm96oXdz3Q0SIwoetEm8dJPrn28dqQpMCDFxP6DR3DN0+vk4qa8t3BTAjo
         TPIA==
X-Forwarded-Encrypted: i=1; AL+hErHdxvT25lB8adiL4zgzSflUmFWMTZCS1UHLS/qj6ZEFBBv7DnyuRdOuQxR1BpO17Mz6zbW9cI8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Qufexhk3VNdqslqLlf31QA8R5iJH1bprSt3Kz3deNoH1guhP0
	CQ8JwCeS9CrxUkbNcoc2Zw73u/nx74pT2xqxlfXSkfuGe9JzVl6JbJk+FDHKb4RDH/LvPDHn1N7
	psxRYw5cGBdzA8lxpA+OBtA==
X-Received: from wmjf23.prod.google.com ([2002:a7b:cd17:0:b0:4a1:f37f:7f0b])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr720954475e9.35.1796054272726;
 Mon, 30 Nov 2026 07:57:52 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:08 +0000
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
Message-ID: <20261130155710.2371874-25-vdonnefort@google.com>
Subject: [PATCH v5 24/25] KVM: arm64: Raise PKVM_HYP_REQ_SPLIT on guest to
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
2.56.1.839.g22a8290db9-goog

