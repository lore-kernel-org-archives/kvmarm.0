Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054258;
	b=z9bFw3V83zfW5iEo/StNYCHpfQKo5lpgNwb8Zph6hPkQDGqOrjN36kNcfrnjJfUQG8KJ
	 vPQ86SD5llWQLBTqJxwCfoW2O5ONiIO8ta+ybNOHezj7M7j+SKCVybJRuEKBurS5pxrej
	 KB3NZKv1pVWXLG/B4QviQtUove7q2G9cxIFpg3CYx3M6ep+8kwnttVAieuPbAmb/t/0Id
	 pF5B4ImmAh4pLRTPlVRiIRydxR84pttG8AVDZ8trgn69TZdEq62Aag+RwcZcp69ImCH2e
	 JOUZGayognFh4omQI9pzXh4AVnjUtym2avOPNQ/GkHvbJcKwtJ+9ZpO6vB9lcEwKfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U3iz2LmWKdSdfaXFckNT1fHf3GJiNENh4fp9qxxA9Tg=;
	b=zRftR1jNwwHcNWz65sIEmMM7ptakhGex+UvP5DiqQ9tNCGVtSO7Ddd5ZesXlrD5124K/
	 fWwMZ5/YRdm5FejiWyCsVnINqx5LcIcFUWaLQlW0JuZMWFE/U46YgeYaVkggR+uB/Ra1s
	 bYO+Kbe3mzB3opnmFVVETDZHadFKYEw++J80ej6WD68vCQ/g0Njgkjbjnc4uXniiJxzUU
	 2Sy4F9AooYXAo8usAm6pfgaQJKUzUZDwJtm9Vgjx2oLfdbhyHbHRMcvAlZsfaGnwgJn6O
	 LT4/KWC4YAsco0ZJeAZV0k0Yh7XQrB6AO+Ox8T+dQNdtKRgeO9pLfe0CKq3UqJ10c3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlAuPy2k;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412E6606A329
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlAuPy2k
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a7c864000eso6265381f8f.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054257; x=1796659057; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3iz2LmWKdSdfaXFckNT1fHf3GJiNENh4fp9qxxA9Tg=;
        b=ZlAuPy2kIUCYs/hwZitPc6VE+P0JOWKNuJrGGHO+eeQHgMtAcxxDzhyEpT2u6emSiE
         2MnHxch8n9cPlcdLhdeQlSLUpoQA7AsPFofKx5DnMK+1XFPwWT9uuBsEZ2KOYgC5Ccdw
         Y326U1MYh755U5klWFb0FRuB05aS4pULhjC86xnCFcqB3Z4yefYeu65gICfVVx+VzcNh
         HX8ZL8ednH01Y2toB20NbawV4yeBMkXCMnMpL/qNVxS/TvwV4bNyjVQynvqmliE8JD78
         TFHmtJ3ht1GaK+msj5JksO2cl6AQCpl4tBJeQDcU+xEapNU+Ro4nffP8b+3o7ZvOh+2v
         ylxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054257; x=1796659057;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3iz2LmWKdSdfaXFckNT1fHf3GJiNENh4fp9qxxA9Tg=;
        b=23y/32I9dILXJPRYKm/K/1fxBkF3lXDeFxyQRF/mN2bv1x9CoOITi9Fubavt8HIOmo
         cqmfRVtKHfaeHpbDyw70BkYJdcYqsFr+sOuEU2QqLHF5BSfruHhmFnhcVYmG+3p/jPkT
         VcmxqhiaoSyRdhqN9qyu/RUkufjWY3wIa14cGnnZUP6OIIfGReXqtrT2g6Kh9hYCUe2u
         iWy9FAFADW27MaXkdanoIBSOsmRF37FERKXeC2GEBfzpcIt7kJN8LCpC46Nk1rzuOGUf
         zktyhaNXby+vfV8J0mjqT7qxGyH0zC5HswBRKRvvTbDmit01zxb0kF6XWd3V+xc2EOHV
         h6Jg==
X-Forwarded-Encrypted: i=1; AL+hErHQq2gbzQKTTvJZuTN/pA6I/YgDgrc2CamD4ADmAS9d9LfUfjs1OUbfK0//eewICqiU2bUWgJA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+OdoO8tNlNnj6kfA+wfo8cs7+09TmqcMjGEkevxbxtngD9rtuV
	jlZYTv43dL62yOwRu44iwMldopkD8ckV8Jd8lzv2Pcz8M+cx6ZkYUcy0yfXnm1BwuJTmDZUyY24
	9eVGMTMKXp0mOrlBAnxZ38g==
X-Received: from wrme18.prod.google.com ([2002:adf:e392:0:b0:4a5:83f6:49f1])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:400b:b0:4a8:dbbd:69ab with SMTP id ffacd0b85a97d-4abb4f58c75mr65368832f8f.27.1796054256383;
 Mon, 30 Nov 2026 07:57:36 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:53 +0000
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
Message-ID: <20261130155710.2371874-10-vdonnefort@google.com>
Subject: [PATCH v5 09/25] KVM: arm64: Add a range to hyp_poison_page()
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
2.56.1.839.g22a8290db9-goog

