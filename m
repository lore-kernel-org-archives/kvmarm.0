Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136998;
	b=vSw91+D2uqUgGW4E3kpAcP3qH7hhMRsCsyU4/ucexEnbnPbMnwTTMfMrs+laoit+V0LL
	 uc6Rld71ikCKnmg9r48onDDsLPfevlCBh1TzSrxpOa2JxKix2X5nEwLbsRGXl57rmNJkA
	 DLgXYF0gnHFW9tNDR3UraPcw6Xw5dE+SPfb7FyMtRR/axCr5V0MerDQoe9Qm5Jl0TaRvz
	 0E3h8kjacu1vY1QThuNZOkwfZb/WUX6Zb3ksdLOwQtGOxJrQLbVRtqp4YX51ofikUh44d
	 iHSqe63szWq4KIFYBpQJzDzpNHYeVjmss5px/pOzs5ax0JtxMiTAgjiYvU4egf5i3qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
	b=NbKqnB3mHBipfQCknJJF3lImlSISoGOZ6CZylZwEBKdsQaL0vzSRSEmxvpz3LEyoUSet
	 nflN0TjHfxeR79a7Fv/h9fALEJj1yaeySNDrk4/7Alp8ko+HWJZoyPp84zfcRpsPwGLOl
	 AK26bYfSvzRgInylIbt2zEzf2ne0+hNUocKFSI9Skm1ygzWNOndQzVEYarP7gMKpVA8lJ
	 gPpUgpZy3TKqUxl1+GRk91MJn+mhSkK/SxRV0gWiWigzlfLrFCo2Obo/rM4pjlLxHTRwW
	 IvlolvtcAipWMv7SgquuOk/tphBiMqldjAKZFkHg+8zFwlF3vwak43RUwtSCroi1tMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pUWAHgF9;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFB9606A32C
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 14:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFB9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pUWAHgF9
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c42888c50c4so1083658366b.0
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 06:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136997; x=1796741797; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
        b=pUWAHgF9uncQYuBdRWoeoRfZqr43oZsrEJq7C1qYObqsbhXXVdAYLJaMU6R+9sAAYp
         ugFjdofsvow3Qj61t6loGaP0cOnIOT2v3yJ9F/XUHCJZ4xSNPOv598W0YZMrJU7y7Ofj
         jDLOCeOxZWQcr+2+5nRFXgnWf3+5WNX33XiQ6hublBQRDk26KCkag3KBlkOVGxo1sorN
         q2YFv9TUZcbinUGT9icr81AT7HuijjW/wfJp4lDs/aPu0KJ80/jwfWLthDqCNi1obxeV
         mJkhkOzvDM4NCfT7lOf/dwGhk+j2Hxb3WkkA2jVyfs3lK3xaFvqkw362NeIBFp05DRB8
         xZhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136997; x=1796741797;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
        b=aVB90kKwaUcVSWsQxZXt5It9AM1jv6sKcxvkuIVkFcU57xDU3qX2f7a7hJtObssKhj
         ovjsJzo1c1gFjf8Npp+Nt0/OJB8krhscoble+7+Ajj1Y2RSaKmJgFWRteeY+jTBKYcMF
         Lk0R1uDes+3B0Qc4M8cpTpx2EP4ah57SkFpDU6izO+yCWdU4bx+x9Kzxcx1fQ3OB0JH+
         1547aXfTUDZ/VAmsB4U16hIs3KoupON5bD87vpOfxbWR5wsbHlRLXMXKwRLDxrCPmVGw
         OEFXya8qGLJmYc55gZsRjIQp8qVFRLqRfRSqni6gOrwNt4td5jxMC8i9zr3oM6C1e2iu
         PAew==
X-Forwarded-Encrypted: i=1; AL+hErHdYRkpm2hAVSPfJyiJED+PRGPkZuqZIHKPTGKIuFsv7MGdcHapCPtMsAmYlV42PAtBVVD54aA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Xmnz9vZGkCr7pCfF/oYxt+MPfEX4GSsv2DR3hDU6xxnKq2W9Q
	MXYjICWAATuVbAoS/u/vXF8F9un2rIYNCqrx1HMqWCx7ljLyejuwX6ASC/Lo+7aqjNwpzAbfRyA
	+4Q==
X-Received: from ejl10-n1.prod.google.com ([2002:a17:906:514a:10b0:c40:695:b1d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:608c:b0:c2e:6a4f:a88b
 with SMTP id a640c23a62f3a-c513a1f5c8cmr2988312066b.0.1796136996282; Tue, 01
 Dec 2026 06:56:36 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:23 +0100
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
Message-ID: <20261201-mte-page-helpers-v1-1-5aab4a7a7ebc@google.com>
Subject: [PATCH 1/3] arm64: Introduce mte_tag_[clear_]highpage[s]()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Add mte_tag_[clear_]page[s]() wrappers for struct page *, named after
the linux/highmem.h APIs.

Use this API in place of the legacy (void *)-based API where beneficial.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 36 ++++++++++++++++++++++++++++++++=
+++-
 arch/arm64/kernel/mte.c              |  7 ++-----
 arch/arm64/kvm/mmu.c                 |  2 +-
 arch/arm64/mm/fault.c                |  4 ++--
 4 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index f491682ba418..112ee5f3fe86 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -8,6 +8,8 @@
 #ifndef __ASM_MTE_TAGGING_H
 #define __ASM_MTE_TAGGING_H
=20
+#include <linux/mm.h>
+
 #include <asm/mte.h>
=20
 #ifdef CONFIG_ARM64_MTE
@@ -47,6 +49,24 @@ static __always_inline void mte_clear_pages(void *addr, =
unsigned long npages)
 	mte_tag_clear_pages(addr, npages, 0);
 }
=20
+static __always_inline void mte_tag_highpages(struct page *page,
+					      unsigned int npages, u8 tag)
+{
+	mte_tag_pages(page_address(page), npages, tag);
+}
+
+static __always_inline void mte_tag_clear_highpages(struct page *page,
+						    unsigned int npages, u8 tag)
+{
+	mte_tag_clear_pages(page_address(page), npages, tag);
+}
+
+static __always_inline void mte_clear_highpages(struct page *page,
+						unsigned int npages)
+{
+	mte_clear_pages(page_address(page), npages);
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
@@ -58,10 +78,24 @@ static __always_inline void mte_tag_clear_page(void *ad=
dr, u8 tag)
 	mte_tag_clear_pages(addr, 1, tag);
 }
=20
-#define mte_zero_clear_page_tags(p)	mte_clear_page(p)
 static __always_inline void mte_clear_page(void *addr)
 {
 	mte_clear_pages(addr, 1);
 }
=20
+static __always_inline void mte_tag_highpage(struct page *page, u8 tag)
+{
+	mte_tag_highpages(page, 1, tag);
+}
+
+static __always_inline void mte_tag_clear_highpage(struct page *page, u8 t=
ag)
+{
+	mte_tag_clear_highpages(page, 1, tag);
+}
+
+static __always_inline void mte_clear_highpage(struct page *page)
+{
+	mte_clear_highpages(page, 1);
+}
+
 #endif /* __ASM_MTE_TAGGING_H */
diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index 0aadaabbe31e..f39f1025a5e9 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -39,10 +39,7 @@ EXPORT_SYMBOL_GPL(mte_async_or_asymm_mode);
=20
 void mte_clear_folio_tags(struct folio *folio)
 {
-	unsigned long i;
-
-	for (i =3D 0; i < folio_nr_pages(folio); i++)
-		mte_clear_page_tags(page_address(folio_page(folio, i)));
+	mte_tag_highpages(folio_page(folio, 0), folio_nr_pages(folio), 0);
 }
=20
 void mte_sync_tags(pte_t pte, unsigned int nr_pages)
@@ -67,7 +64,7 @@ void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 	/* if PG_mte_tagged is set, tags have already been initialised */
 	for (i =3D 0; i < nr_pages; i++, page++) {
 		if (try_page_mte_tagging(page)) {
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 			set_page_mte_tagged(page);
 		}
 	}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 0ae2e19d0bc6..e532ddb03963 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1628,7 +1628,7 @@ static void sanitise_mte_tags(struct kvm *kvm, kvm_pf=
n_t pfn,
=20
 	for (i =3D 0; i < nr_pages; i++, page++) {
 		if (try_page_mte_tagging(page)) {
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 			set_page_mte_tagged(page);
 		}
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index e093e8473b5e..73320c11de64 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1072,9 +1072,9 @@ bool tag_clear_highpages(struct page *page, int numpa=
ges, bool clear_pages)
 	for (int i =3D 0; i < numpages; i++, page++) {
 		WARN_ON_ONCE(!try_page_mte_tagging(page));
 		if (clear_pages)
-			mte_zero_clear_page_tags(page_address(page));
+			mte_clear_highpage(page);
 		else
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 		set_page_mte_tagged(page);
 	}
 	return false;

--=20
2.56.1.839.g22a8290db9-goog

