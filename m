Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298775;
	b=H0VrpKAZZBYR9GffV30vF8Ao0ZNofYALf1kOLxTkGflgClQx1rL7AD2SH6PLOQS/cls4
	 hhaSGY2nz48PNo3CYno/YgutmPY6vLIsaZfQnHsI+XH+ktukA5tPZKGj5rUSy+mx8CKl9
	 28sIHAlmsaWCPvzowhOIabx1ALnvJEyBQO/ukP/dwGvUlDluecKpTHr82jv7RMMM6sCfQ
	 +SHwQPm/aZq5qjryN2cd7yNEOZHBsEwJSZjNY6qXkKbvBem30vu/27AGTllUGV8/9bPz9
	 DSO0WrQVs4xuJVQ27yeIKGQsXD7B0gr/KEgmtHKNo4CiUCZH4277nb6koHNbqwgYd6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GYhReIbOyiTR1cLYiEpFFna0nRTqsmLlHlkpWCiI4os=;
	b=FOqhdevrTwrG4decMo5/Y6qNVEh78X3SXB3pFX2PYoLiPiSBgVv/45c/bz8DZKbveJbK
	 r0qyY0b9NCzpeQphGYnt1MtVLHB+klALJ8da8Lc1Def3u+6tis2yUMGpNVLitVMkHVJwB
	 ZpgR4V07+mb3Y/dUnXuiCSf0DYyeRSKCnzH+mHdrQypc0YJrBuaJPKnW8KHmhQAaaIi5/
	 peO8f27zBsZinfiJLloe7GbsYXD+FRDlDX/PQduRe0WJzZIYPK/zhDgTTVzkktnTH2eNR
	 lWKAWfE0TQt+4mZWkZNNKUuffAIS8JhErr0K063llgE33P04tGuRjp1YDF38OdWgkUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bKOgJ4R1;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB66606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bKOgJ4R1
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so100804325e9.3
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298773; x=1796903573; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GYhReIbOyiTR1cLYiEpFFna0nRTqsmLlHlkpWCiI4os=;
        b=bKOgJ4R16inNi0LAPmSdTybZR+PM2DevHd/TeQMAuHIYJkhrwWydeSpx0BJItc2NhY
         h+R5YxGVtRVcCTkyI05RsioFpl+JJW4nEkAYqntxwXiGnR7Cokfj6w1tTAbyZtkm64H+
         0pNykjyTR7kJtarELfUfIwS8bl+BQwoOaabyDXmMq3d91QC5L5JbpCR+tn8tVG1cPxcW
         C67MvRssrj4BGUyS2w3pMoooTcCwZ9X0ALgjEqrnY2rWrkuyIMEtVfzwaaVN6HmGHlZt
         SxAQAky/e9TsDMX9ExZKK+WwNHkNYBCdW6D9ULg7HzBBTlgxrk8zWhesXmKJ0ly89STO
         4xMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298773; x=1796903573;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYhReIbOyiTR1cLYiEpFFna0nRTqsmLlHlkpWCiI4os=;
        b=0aaMugCBcLLjg7tXX5bsugzD6dkS6NC78toQgTlj9Yc7y/xvk3iUTYyoVMONwaaEI9
         qC7faEPGh6EzH+3oSfRTk/kr+LoBjiJC2R1BmGRB4evLG3Og6lqMsDxhZc4ocsuy3Vpp
         zanvxh7nYJiO0+NGSWO1gKGIkSmta9FXE9k95ipb4fWAVJ1137TfABnzWfQbhfIETvk0
         FSMVmvmTgprzgx05q0PYpKXo0jJmrJLDGM9fiWkrhbk+lcBOMWWUrDkKqOdtL4TH0cRq
         oICIQ4vX+0efBm3YJ+PPbgw+PCuborB3jYvJ4bZlprpO5ibk9DNhk8a2NUsfz38LXJHg
         Z7/A==
X-Forwarded-Encrypted: i=1; AL+hErHAhp7pdOTikzq+AVHycku7zFdZeuCtGsmviyJXW3CMlo5Z1zgxhiNyVZNN27sGZl5sM2CTWb8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Fj3/capkwazIfEy6iNyFdyXX8UuGYIFd9I2mLVWoBrwLDkRiY
	BJe9OrL7JODFE6oglDknNQSFkieW6oCEKW2IgmpOSc8rV9YbmKmUiJbQ9qpBaHMfH0KFOLcCtoY
	Thu5YGOBDIs0tnUeVhpRueg==
X-Received: from wmfv12.prod.google.com ([2002:a05:600c:15cc:b0:4a2:11fa:1981])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr779621465e9.23.1796298772736;
 Thu, 03 Dec 2026 03:52:52 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:54 +0000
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
Message-ID: <20261203115209.1690207-10-vdonnefort@google.com>
Subject: [PATCH v6 09/24] KVM: arm64: Add a range to hyp_poison_page()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for supporting stage-2 huge mappings for protected VMs,
add a nr_pages argument to the memory poisoning mechanism. Use the
existing __apply_guest_page() helper which speeds up the process by
using a PMD_SIZE fixmap when possible.

Also, rename the function to hyp_poison_range() to reflect the new
capability.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index f14bcc1b0de9..555566bbb9c2 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -1299,11 +1299,9 @@ static int __guest_check_transition_size(u64 phys, u64 ipa, u64 nr_pages, u64 *s
 	return 0;
 }
 
-static void hyp_poison_page(phys_addr_t phys)
+static void __hyp_poison_page(void *addr, size_t size)
 {
-	void *addr = hyp_fixmap_map(phys);
-
-	memset(addr, 0, PAGE_SIZE);
+	memset(addr, 0, size);
 	/*
 	 * Prefer kvm_flush_dcache_to_poc() over __clean_dcache_guest_page()
 	 * here as the latter may elide the CMO under the assumption that FWB
@@ -1311,8 +1309,12 @@ static void hyp_poison_page(phys_addr_t phys)
 	 * host stage-2 and would otherwise lead to a malicious host potentially
 	 * being able to read the contents of newly reclaimed guest pages.
 	 */
-	kvm_flush_dcache_to_poc(addr, PAGE_SIZE);
-	hyp_fixmap_unmap();
+	kvm_flush_dcache_to_poc(addr, size);
+}
+
+static void hyp_poison_range(phys_addr_t phys, u64 size)
+{
+	__apply_guest_page(__hyp_va(phys), size, __hyp_poison_page);
 }
 
 static int host_stage2_get_guest_info(phys_addr_t phys, struct pkvm_hyp_vm **vm,
@@ -1384,7 +1386,7 @@ int __pkvm_host_force_reclaim_page_guest(phys_addr_t phys)
 	if (ret)
 		goto unlock_guest;
 
-	hyp_poison_page(phys);
+	hyp_poison_range(phys, PAGE_SIZE);
 	WARN_ON(host_stage2_set_owner_locked(phys, PAGE_SIZE, PKVM_ID_HOST));
 unlock_guest:
 	guest_unlock_component(vm);
@@ -1412,7 +1414,7 @@ int __pkvm_host_reclaim_page_guest(u64 gfn, struct pkvm_hyp_vm *vm)
 	switch (guest_get_page_state(pte, ipa)) {
 	case PKVM_PAGE_OWNED:
 		WARN_ON(__host_check_page_state_range(phys, PAGE_SIZE, PKVM_NOPAGE));
-		hyp_poison_page(phys);
+		hyp_poison_range(phys, PAGE_SIZE);
 		break;
 	case PKVM_PAGE_SHARED_OWNED:
 		WARN_ON(__host_check_page_state_range(phys, PAGE_SIZE, PKVM_PAGE_SHARED_BORROWED));
-- 
2.56.1.911.g883d8bcb20-goog

