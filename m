Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137000;
	b=QMFgB5hwG3OC4myvEL7MFTyuv7j4VG4NWhxYm9T7aMN3tESLUpJom1HvP/7WL6+B0wWI
	 K/G58oZpvIW01gF7MffCE64Flf3n6WZBtbD9lqFWZquEld3Rejra6eMdh6QiaEwVSOjTA
	 400ITOOwUVuRwRgOXfHYZAlWg9sGXq7dadtRkSf6WxNRT1lwZPbA0tEdq5ueVgp+SPJx6
	 x6TlSSqyTCej51OnpEeEHHqEmeoHMBoOGsKSYOTdfYv/v+G7sXB9ENkq3evP6cPWpQ6rR
	 DtjSBb6galv0rkN4GCtYx2ku2IjzUx+zhKeYHcUkmd8uiVR4d9tE0W2JZAoEgMIDMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
	b=gpkBQAN4aK5QYvP8sX70o1RCstg9ADJ7FcEyrWXh5VNL0zCy2V1avLPL5qVK3T+Fv9Ze
	 IibefLRc1p1ab6mdSN5Qdq4Uc/DdkU6TJPoMMJ3+JfmSr8vB2k5sVIHYYFGofqBvl0l2X
	 /Pm7CDci+fwNzocj2Imo1NQkn5VGpirLzLFHiKPHMhAuqtmFmOAb902c8paDAhnE+MXLy
	 tw8a6nUiS6tfXKmKsGXI/yB8dYguDHBUcLg4pPMnS8KL3CzQBIWoIq86V9+h+DbhwDBos
	 JUQRerNBw4hprxcJYzmWJPaJD5p/Aosp3oOlGHm5Ouu52XTcallHB0dK+pRt6aoc8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdUOF0mO;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A551606A689
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 14:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A551606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YdUOF0mO
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c505eecba6cso898008666b.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 06:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136999; x=1796741799; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
        b=YdUOF0mOWRaVDuwHdfA3Gb3IjSA0rXOVZXQvKnOb1juYjbZ7i7R8AUKLp0kRaqQtmf
         cLXktvhRXuKm78BaBZe5kgl7hzMNVWfMnyNtqisKQy+AdE7pXKQDarzCFbQRKtR3CSHT
         LYGKdiAdCKtXcGJTDld40ur7Qn8KvCMeD6bZBPPPzp83ipuyyZ7zKpqwx/VPD1T03XW/
         YdnJ+wbPqIoR2z7i5k0KoaKLogt3LF3xA7Tp8hobshDTYmNK8F0QfSoKAJMONmWgB6fc
         0owjtokROOi9oTHZtY2kHJ7KPl6K8urW2keNvF/5hep+u/OZOUAFlByFiLrZTl49eU5J
         LSEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136999; x=1796741799;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZhArNW1XYuxvJiplAhdrM8Y5XMoViLvx2HKIp8EHpQ=;
        b=a0QELFOdxdfNyp/CFm3Qg23lD8L2i4eQimXlglxWe91gHbb8y60SzxuI3UQA6dqk0R
         rmyPjKEjowO1Ul9fmeZm2t+b1YxRIU7dDdmR9hpOOQvmQzKAqfDs1m+dVFv76DOeYXur
         FDUOxeKhRnAI5tI4eVzAhkCpmI0XBX93g/GAJSMTkjsIspXJS4zJ0Cfz9TIevKw+y9Fs
         qxINL67/0KCKG8PzYyyuI1HIjMsF2VEDiMaeOURAwtS/KzOvQZIL41DonNiUzHH5echF
         q535SVTboJIZ4q8FURJEVw8bAGR/gzNe4qduk9PkcAdjSxnyN3ZdOsmOljM9jNmOdx2j
         PW5g==
X-Forwarded-Encrypted: i=1; AL+hErEQUz4FXonJnuF3b5rXPBpoTafPJwa+rYCajokr0wNjskyouI9wJbKCYkD4u/9tRtnjg5L+vOw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8mjf2MAqeKa2hlUTo/6zwBorG37faIPgF+f8kF8+H22n9ZJNby
	8i1qFZ1/vM7vRxGuHZpBytSHDqJD7Mu/xQfQ4VV3vpOXl/ikDuxETyUu8fjryzHaIIfEGC7ONYy
	uAQ==
X-Received: from ejzh24.prod.google.com ([2002:a17:907:91d8:b0:c50:cd62:3dd0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:b053:20b0:c46:7645:86c
 with SMTP id a640c23a62f3a-c513acaf9dbmr2195638066b.47.1796136998526; Tue, 01
 Dec 2026 06:56:38 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:25 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-3-5aab4a7a7ebc@google.com>
Subject: [PATCH 3/3] arm64: Remove mte_clear_page_tags()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Convert the last 2 callers to mte_tag_page().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 1 -
 arch/arm64/kernel/cpufeature.c       | 2 +-
 arch/arm64/kvm/guest.c               | 2 +-
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 0b429f8104f7..8f4a5c1d3b27 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -82,7 +82,6 @@ static __always_inline void mte_clear_folio(struct folio =
*folio)
 	mte_clear_pages(folio_address(folio), folio_nr_pages(folio));
 }
=20
-#define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
 	mte_tag_pages(addr, 1, tag);
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.=
c
index e817d49037a6..b622077135b4 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2288,7 +2288,7 @@ static void cpu_enable_mte(struct arm64_cpu_capabilit=
ies const *cap)
 	 */
 	if (!cleared_zero_page) {
 		cleared_zero_page =3D true;
-		mte_clear_page_tags(lm_alias(empty_zero_page));
+		mte_tag_page(lm_alias(empty_zero_page), 0);
 	}
=20
 	kasan_init_hw_tags_cpu();
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index 78020e1abaa8..e7ce89c232e7 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1074,7 +1074,7 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
=20
 			/* uaccess failed, don't leave stale tags */
 			if (num_tags !=3D MTE_GRANULES_PER_PAGE)
-				mte_clear_page_tags(maddr);
+				mte_tag_page(maddr, 0);
 			if (folio_test_hugetlb(folio))
 				folio_set_hugetlb_mte_tagged(folio);
 			else

--=20
2.56.1.839.g22a8290db9-goog

