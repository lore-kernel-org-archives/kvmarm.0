Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054255;
	b=BgaCJH9JyILFtgOv7scAdIsNcuRKprrLyYgwd+z1NfrSwQEq3wFtsaRYWSwKq4Onj6bT
	 oAL+Atf5gM972b37YGGt1zxu3VXVg8a3QJ3J/GQ45FodubO7wQxHpf9XytVgGMMHlB3Lc
	 2AaEY1ketpPYUSqhKp6jKGU+AkWyPcuUS9C3ebz8HgCZe64H97srkc+8Mj9ZaYw/nAU49
	 DKj35qKlblyEVu2mZxKxC1EsPnnpSuhiAGxm3vILOrRjfPYD36+JYbh5w3S7R2hqxeBAV
	 7X1r0waXuBpDCMAlly0FQ9rw5FP6V/fgVuBR1cGmlmn/XbpM69rXygGtC4HxyiS8HQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2FNE+6IpjeQLtF+sbNZwqVzACKK7Sbbs4krlKlX7IZw=;
	b=ypIJ6IIA1W2pPng/+Siv+caIi+xDgR/tGNFjT58U2ItBztoRM5wmg5Pp/Yn0ZpKfNydz
	 FFbCUKaijSQ5E6nWc7z8ckBe7jPKap169IRa6dGywjM1/a7gxA37ftuKK9fydncJzQXmn
	 sBfC8Te/NGR8u0gQ9VynA6c0jLqtDLbU+NUYpt2DiCOHk+Sp9zy7BYpnPvostVscY6IoJ
	 K84BltLrkkOx8+UgjxsoXkoruYZzXn90Y9BSfSfCPTrRlh7jUxrgSoyp1QIpZxVAtpuzW
	 cDJZS0WxFC7La4wijgOzFMlwa5liQVYkIYIVscU8Dlo7kNfXrz4dhm5RBOGpcRqMoLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Knyl7tgY;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C7D606A329
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C7D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Knyl7tgY
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so22047325e9.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054253; x=1796659053; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FNE+6IpjeQLtF+sbNZwqVzACKK7Sbbs4krlKlX7IZw=;
        b=Knyl7tgYHCLmrAZG9fy/ueDY25/tiPFALKtK6295bMhZqYyberqVR+yJJJOFI/jM4h
         q1XgcWxiMrfgcwRUtvkMHNu0aG6g4IsfUVQbdEWvPbZFDkB5jkE/dad0UabNNTocfFlD
         hNi8IH2UED+t/eM6uynYbrW3tYreaPkVoAFJI2eESYyiXIQ2Wgmkn370pc7gNkH5Tt12
         9b3WjtPw5DbNXiRQLlvh/qXWZ1ju6xFc0sDUXtvDelY2lPqJL3La/BHgVI3wbxs/Pxgt
         H+dkyAINcXpmW/99TMiHjF/4cZOA7TLzxwrF5BBl9dAUD9aoFkKmhGmJUtk89vrQ9HHc
         KjFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054253; x=1796659053;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FNE+6IpjeQLtF+sbNZwqVzACKK7Sbbs4krlKlX7IZw=;
        b=jb893PqQtGvzDQTl7jjgLeRKyVAvN2rKYCg166+Y1XV6bbV48YK8vn3Jp2E7jZEq+i
         KsxKUZYOY+KyP1FIVk+5OrvalMf+tORciVzAaRpfWplvFr8A6NfJ8F9Xqkfjfue5u4sv
         roPRGLhyFfZPdSA+vHtDYI7F9akp0LGg36ibJI3vkXfD+XyFnOC994PzXCcKc04twgCt
         6X3U2mz1NKFmJjW5DgKjuFUfsYRG2l4H8C/oh6JB1o9BlcjuXksWznLHDzUqEWP7p082
         8f0L7U8jFzuoDYcHXlSgRZkOMtXJ2y0HDuVqFavSLibW0AKEiRUCtdn45WmYIR84HXPT
         PXlQ==
X-Forwarded-Encrypted: i=1; AL+hErEydyM9xdk8V+AlBRF9D+x9kPP9rkKTJs67dT+a55Q9gCukdRkibJdNHGZ+KUgpnip44nLTsYY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8lyA8D5ZNbtPZjA1lWG1H7CIx2b/6s/Er7NgdnCwTEO2Mym+Xw
	MK+1Sq5vsQwMXDakIMetRA6h8yR6af3MerZnCEqm/QWosajusNal4LXp1RFxf8hcF50rPweHsfV
	04I/idA9Kc8yPJ0j66tDAuA==
X-Received: from wmbhb5.prod.google.com ([2002:a05:600c:8685:b0:4a2:df9b:ef74])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr778715405e9.29.1796054252826;
 Mon, 30 Nov 2026 07:57:32 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:50 +0000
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
Message-ID: <20261130155710.2371874-7-vdonnefort@google.com>
Subject: [PATCH v5 06/25] KVM: arm64: Reject zero-sized ranges in pfn_range_is_valid()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

pfn_range_is_valid() validates that a [pfn, pfn + nr_pages) range fits
within the physical address space, but does nothing when nr_pages is 0.

Luckily, there's currently no existing check that could be evaded.
However the pfn_range_is_valid() should make size trustworthy and 0
could be problematic. Explicitly reject 0 range size.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 8d5bfae67396..385a7ed12b3c 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -400,6 +400,9 @@ static bool pfn_range_is_valid(u64 pfn, u64 nr_pages)
 {
 	u64 limit = BIT(kvm_phys_shift(&host_mmu.arch.mmu) - PAGE_SHIFT);
 
+	if (!nr_pages)
+		return false;
+
 	return pfn < limit && ((limit - pfn) >= nr_pages);
 }
 
-- 
2.56.1.839.g22a8290db9-goog

