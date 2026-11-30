Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054271;
	b=nsm/NY9MFHAFgIUXCbb8AYfh3r2NW0SLaj3d7K7A1mnVWueHYzVx8ipOnkrs5lHLNbce
	 md6HbU2GMritnXtYIk0IjxhHhIhd2HoXuRFeQSAo08xrgkwdjWkY+sKa/4E33fb6Wixfx
	 4WQr6Uiet8bGze/A8I2gMyiIO9i/ICOeiCe+woEkDfnICTALF1Ik0h+eROdj7CFMYPvdE
	 97RGH3K4Ad7ahsgh9+jgFJ9w2hHJI0LoGKuVDyAUqaHO2ZShBDs/4biUCn7X1aiJZOL8D
	 sKZcUvOG2UwLfvIKnSnjFBuQlIfOyDDxzk0B5hjLA2yOsj65I5iUiHBnQqq8wSw0a4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Bzl4YnopPzAArZXdMzDPKx64oWgW4tXfVu49VFO+qxA=;
	b=065QPIHOZhCBur/ScDQPgqPzLoMZVlBGh562nSOnm+UjNYli0tGYUhc4QRMlz9O+PsxV
	 q8ef2tPCf/fsxjQ8T2pmEnYFD4mZV74S5UeKnId4WAEjDaRABHB2hAeFC7Y6cxbsjNRsj
	 lz8mkUefUuNtZT0/qZdk99YEPKYRs5AFq+/v3XnUX/TIiHSTl3BLk6a85g4hMTGJtbojH
	 AK9SOGYbaMmb/9OE8fzFkbGhCkd7Di5IRb79qTvBmwKghxl6WLcI46SNanztW8ukkAva5
	 HbrlHOb1nj9WsIdEQeZ580wiLHvxntxFIoxRE+0TXpOK4qxkYSWpRQRDGXuiKMIHZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HnwWVYJt;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5F8606A329
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5F8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HnwWVYJt
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso515968f8f.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054269; x=1796659069; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bzl4YnopPzAArZXdMzDPKx64oWgW4tXfVu49VFO+qxA=;
        b=HnwWVYJt5Z4VaO86tp7WO0B+kXNV5mNkLPwsW1HxK6Xih8wv1lXYkEC83o8NYlW833
         OeAndsUjAqBUKkKVzwGSnAbCuPATayPDcZ+cJ0No+n1KhhAun1hlIzpxollTrxomNbp/
         dF7vujVCKMXYc7toCRFPZ9CSLENULT2vah70SCLCKSNzroW/X+SuIT1kl6fDNykqAlh/
         GNRtP/VhZRh9PdUfWrSj11ef9Yu+vn5quFC9e7htYAHrnpzSSzi9+3KArIi1H/jKuN0I
         ZTg6ZMXygy0Qt0LLUGVfOC4AZfaSpZl8zUQOQldt+WwCChFDTCcb2Puev+Ph8xAhvZSk
         4rhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054269; x=1796659069;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bzl4YnopPzAArZXdMzDPKx64oWgW4tXfVu49VFO+qxA=;
        b=htQnPHCWZPCCZECYBPV/cP1mrSGR1qzEvO8uTBWdoA3na11nFmp+53jSdFe2AdfyaZ
         NnqePUFOZ2axUCRw7sMdBrz9eamHytsrq6DeczbAjKFRnE+yX0K6LKe88j0E78VBQm74
         CEOrxAwAVh+/ezxZe5r8mx8/hbBvEPOMNc5pBLj4ctdpWZq3GzbCDkFWPq/+6EHB2Iid
         duoRneO0VA4L/CQuHgfVlaf97HBXDU+jlPH6T+ZdSAJEjxV6Lm0Lh/MFtTlHYYWN1+MT
         efTTx/MfVqUn6qWvJVelXJvl44bF2lBD3ZS/O1hDVwaKbme5zvme12QlON4Pr31Llq6N
         9ApA==
X-Forwarded-Encrypted: i=1; AL+hErEuGRUiW5mJDWZEtjoqo9HHPsgFFc0/7g63wdwuIioKBzECLrGmU5fkE5+3fiC6tzMkiCKxe/c=@lists.linux.dev
X-Gm-Message-State: APuU4Z97GALFrkJh0RUsH5DmTV5Jo3imJxqLlQLtyo+DIpCC9nhRkYc7
	61354uG1ibAwXxqf+3bdb2XYSjO+xYoo0uskorDv+Wa94WOu/DmCOW//qNb06RqsrCYOMNTV1jS
	1pNmaIsQsj2bGQoR9DPFHNA==
X-Received: from wrsm13.prod.google.com ([2002:adf:fe4d:0:b0:4a3:2183:2372])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2c0e:b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4abad5ac62emr69133633f8f.5.1796054268812;
 Mon, 30 Nov 2026 07:57:48 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:04 +0000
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
Message-ID: <20261130155710.2371874-21-vdonnefort@google.com>
Subject: [PATCH v5 20/25] KVM: arm64: Return VM handle from host_stage2_decode_gfn_meta()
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
2.56.1.839.g22a8290db9-goog

