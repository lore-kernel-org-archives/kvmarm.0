Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054269;
	b=0ezmNMTtpJ10HXBebZoidlUFqTqrEHLLwWfygloL2moju3IpOGCMFF9kJOCdnkcFVPmy
	 UE2OitWLe2kDWunT9SnhVCOcq3bAZjVX941cHYIBRKqTQdIau04nrXKOPgTVlzVVRk3z8
	 vQ3U/TbQk7mtsSfZlLIgqIHx8TaxiiwwQyOJRWuMIkRrkTq6lRBDbwQRcEgrHKTWsfI4l
	 6LYJ41LVEKJq6EC/fs4K1Ph6ranT27F5loK+JIWAc1HpMxPpLjPZROl4buKTinRRx8B12
	 DpZgM68HTuFd3ecTvfoMozuAEP9I92h7SHuDWV7TbcdqoDa5U4VPPWW73M0+Ce0Phzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=;
	b=olEPbHMPJUgU1NYVZRR4IcpG37mQ5aeY0z/he764ZGeKZ4BddHIioNY3pIOLAfDiBrnv
	 48bm6L4zp96eI3TfzjGeB9UCr9rIFkt9ut5y3mYpZ4t5ryhZODDrtlVut3/BuSrvYW6Cv
	 b2CTlqY5CH+cFo2RFX/cZOlM2CdfE5446fq8lEDErZNQN1ycsYhnXplA8pD40Cn7YBXWL
	 9+gUx3UBwaaLkcKOO3lqBrU2iO98uvWKlMrb1iRoll0Jh+idl5OTvpqUw5di/p0BwLmmb
	 v7MIl+ysUMf8czatmRyJH+qIY7eCl+S0QTlMDK/EU3IewhBIPaK5xrLlqaSaDMlpEQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFnIG2Ep;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E20A606A329
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E20A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFnIG2Ep
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso2663834f8f.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054268; x=1796659068; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=;
        b=hFnIG2Ep9Mla3QiB4rI1iB9T3Zq0G7XzADP3tpm5XW0B0T0lX/+KaN9hYt8tF0RTLx
         fM/TV0UlRUdJIdTG3PvRY07gdulSa/gkD4LfvV/VBHBox36o3eXPDkMRX28e0am9Gf5y
         IFAzXYHrrkjWcppY06AGg0c9/DNSeuQJG4pHg+oKvkOD6DodviSsTfJ08VNX1T9tcZAH
         GkzevVzw9cNSR8MCe4adbGIeeA9LWZ9r5AGhvF72qTKL8VFoEERMF46igoBO1sAM82SQ
         +LKY93ovOoagxBUYXiZF2QHqeOw57GCJUzPxphYI8cVSfUyBESW1rb00S2criZHKcuTk
         cg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054268; x=1796659068;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoAfqiKTrahs2EgOMoNpwpEJY/t4xlcjigGsV102NxQ=;
        b=gwYYWMlFBSGIXQtjAIzF6YOoOSGnDSzmqa891PVC/Dc9FyUYEnLsVC6bumfG/3eodB
         FbKNL84ENeJ9udAYjKKbz9tGnMEe8/Q9wKIq2qbqavqKPQO3psbS0JGjoFV6mn8RL3eP
         DLGCEFm7yNDibPjlsg+qAP6Y0t8xNB+TsuRuug++3UiikW7k6BuPl+Yf3yDbKZ5px7B9
         3L8Pr9ii55bIs3YkY/QkCOT6bMbPrfdqoRd34eUpCTNEdoZLXEFA2/65c9sZukoIM6wS
         1egjBhbjPvo/2bXc1TUJDOfppmzGMFGfi9YLWyOniEve94KimshXuk9+hPeKkpHLS8uF
         0Htg==
X-Forwarded-Encrypted: i=1; AL+hErEp9hul6Z8PqpW+HK6HIUos8+xZm1adzA5bo1iAxvAX6oIV1/RgwaeSIgNswHBekYwth6sG8k8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Fs9FwNq1EJQE/QwWZBiNGd4uo76NtjgwVq0PCpMfs51OR4fOL
	rC1Ve2IeCJgLxHc7eSJ96WrF/QzGAOQ0d3gPnBEwreiQpzgWVzHwIAq2yJr6h8qD7WY8ueo6iQ+
	ejvYou27zIhxN3yxbFHLPwA==
X-Received: from wmby23.prod.google.com ([2002:a05:600c:c057:b0:4a1:e44e:ffd0])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c086:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bba5e1b76amr281506065e9.6.1796054267827;
 Mon, 30 Nov 2026 07:57:47 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:03 +0000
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
Message-ID: <20261130155710.2371874-20-vdonnefort@google.com>
Subject: [PATCH v5 19/25] KVM: arm64: Factor out host_stage2_encode_annotation()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for allowing the split of annotated host stage-2 blocks,
add host_stage2_encode_annotation().

No functional change intended.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 90651bc5efe5..cc1579fac6b7 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -589,6 +589,13 @@ static void __host_update_page_state(phys_addr_t addr, u64 size, enum pkvm_page_
 
 #define KVM_HOST_DONATION_PTE_OWNER_MASK	GENMASK(3, 1)
 #define KVM_HOST_DONATION_PTE_EXTRA_MASK	GENMASK(59, 4)
+
+static kvm_pte_t host_stage2_encode_annotation(u8 owner_id, u64 meta)
+{
+	return FIELD_PREP(KVM_HOST_DONATION_PTE_OWNER_MASK, owner_id) |
+	       FIELD_PREP(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta);
+}
+
 static int host_stage2_set_owner_metadata_locked(phys_addr_t addr, u64 size,
 						 u8 owner_id, u64 meta)
 {
@@ -607,8 +614,7 @@ static int host_stage2_set_owner_metadata_locked(phys_addr_t addr, u64 size,
 	if (!FIELD_FIT(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta))
 		return -EINVAL;
 
-	annotation = FIELD_PREP(KVM_HOST_DONATION_PTE_OWNER_MASK, owner_id) |
-		     FIELD_PREP(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta);
+	annotation = host_stage2_encode_annotation(owner_id, meta);
 	ret = host_stage2_try(kvm_pgtable_stage2_annotate, &host_mmu.pgt,
 			      addr, size, &host_s2_pool,
 			      KVM_HOST_INVALID_PTE_TYPE_DONATION, annotation);
-- 
2.56.1.839.g22a8290db9-goog

