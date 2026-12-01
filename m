Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136999;
	b=ddx/A3WVdfKnjsDth5gWCXMSlxvWBCeI9aTQYfB3RsoRQhexpwxIChkIu1g2fSJNbQGH
	 oSL11ChmdoJCV38x3MBKAHe7UoAr67q04cqGYQbG9WhH6VVzSPxy/5lV6ZcLW/M16V0Kw
	 w6d3hr7/6m4uI8o/qAqNeV9FVXWguGUBAFv8arZw6XrASetXal5iU287dAXnD9ZBtzy8g
	 Hs5ffD69LVndfjMAD+/SjWNh1bMl2kJQuIW9LEYDvsx4xAhYMks6+83Z1SvKGBJxxSwda
	 y0D/XHvqoqoBlyBfokM4nt8SFCS7tjCP83D00VXHBnUZhOaBKAQW8n7V3IXhSI06PZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
	b=ZF/ozDoOVgVmolUo0rdK0nahUjRjyRsyywex0m6fT4PBkq1YOAP2iNphRBT3GodfiavP
	 qUPvpqGmvBHt/MY8ufKGVnrdPAajBhMMn97XIsRHRrJv4p7A3QcRi0KwvfPNHFGX7FDCf
	 mk1YR4n6h538eLkKI1HecxmpGZP6U+eaxjT5ti5xoeeA0eRRClgh36dYR7/hgD3Vxhz7x
	 82ad94NhRsWqV9U+Zd2hJqYgddSG0o3m2pLZtpUG1HRQDAii7aq6EK/T9NowxkMGeiNzP
	 33bxWxxTTv5pc3b/wQ8XJYBmpmrIMLNnEQunGWHeQAXWxqgKkj4u8BnkhkJnh3W7bPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQv3Nz4w;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611CD606A338
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 14:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611CD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mQv3Nz4w
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c505eecba6cso898007566b.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 06:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136998; x=1796741798; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
        b=mQv3Nz4w9pQKMouk1vbciK5ZWT+6TwAR/xMzd53UiuZWi3W0t/Rp5W0LnYb/wl0+il
         Z4WUFk/MT6HCB2c5Pv32qzH4TqdlvH+npvbE6NioBCBPdho1BxNzpNTLkMm4vj2p6228
         O0XiDjQNSi5UOGdG6jSkuusU2TnuTtUepdv7qSJSdcBz0/+OPq7Z10LILsM031wnieg0
         ZyNCsn5EA33/BlypGWiHl41CQqOOOpAxB7ocuZXwGqvhxArqnqBq2vQ0LlBNZKyu0Smp
         3UwXAkMLypar6/T+TFISX0iWzeR7XbL9AwIeexrPRACfL0k1vwpOAecDxCu2w3hj1B4A
         j+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136998; x=1796741798;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
        b=kEhTspIGwcL6g5zkTCe857PtLlr6B2L+6a2DANxj/d+Snx9Ub7hZ2+AeS2LWxNLku3
         I+9jASgWWC5Qfqx6/gvktq4iM0LpgHvLeUuunG8Q+S2xujQ8LdA777ybal0oirzqJEZy
         J5f89vxqG4ZUI2Sy0M6mXFaBEn812hljg5nPZWcjjXgNYaIcD44/1ItCK4KlkD2HaLM9
         m8R7LCZCwxsiK7zGHFvPo2Z2Nf8O1v3VmFypCnAnk6mgBg7m2vjls5Z24EVjYAzcof7n
         FHvn99Hr19bWMa+mKVY8/+6k/h1Qr5XYRijJ0CgVYRgwo1Q1u+GgnagXkoxjPOhVHV4b
         E5UA==
X-Forwarded-Encrypted: i=1; AL+hErHGSsynmTppA7Urm42bmu9FpX1O7aLXpAu2Ob57mWZQnPyMr9lRpz0yZvK0r7NW6VXXN+WNUig=@lists.linux.dev
X-Gm-Message-State: APuU4Z8b8E/HVNAPH1v789EiV0Vh7HfC4qfBFVpK5oyTjkksO6i3nPSc
	NqvRjMOM+4FW0tlY6NJVN26ZWZPjXRzfPF/dAb+ODjHlHY6bkQgzVussBTJ1orze4Whd5BVFrpG
	s+Q==
X-Received: from ejcfz40.prod.google.com ([2002:a17:907:95a8:b0:c50:519f:2852])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:96a0:b0:c51:3cf8:7d07
 with SMTP id a640c23a62f3a-c513cf87f18mr2816586766b.29.1796136997476; Tue, 01
 Dec 2026 06:56:37 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:24 +0100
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
Message-ID: <20261201-mte-page-helpers-v1-2-5aab4a7a7ebc@google.com>
Subject: [PATCH 2/3] arm64: Introduce mte_tag_[clear_]folio()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Add mte_tag_[clear_]page[s]() wrappers for struct folio *. This should
prevent issues like what commit cbf47fe57a56 ("KVM: arm64: Clear the
whole hugetlb folio when sanitising MTE tags") had to fix.

Use this API in place of the other ones where beneficial.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 15 +++++++++++++++
 arch/arm64/include/asm/mte.h         |  4 ----
 arch/arm64/kernel/mte.c              |  7 +------
 arch/arm64/kvm/guest.c               |  2 +-
 arch/arm64/kvm/mmu.c                 |  2 +-
 5 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 112ee5f3fe86..0b429f8104f7 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -67,6 +67,21 @@ static __always_inline void mte_clear_highpages(struct p=
age *page,
 	mte_clear_pages(page_address(page), npages);
 }
=20
+static __always_inline void mte_tag_folio(struct folio *folio, u8 tag)
+{
+	mte_tag_pages(folio_address(folio), folio_nr_pages(folio), tag);
+}
+
+static __always_inline void mte_tag_clear_folio(struct folio *folio, u8 ta=
g)
+{
+	mte_tag_clear_pages(folio_address(folio), folio_nr_pages(folio), tag);
+}
+
+static __always_inline void mte_clear_folio(struct folio *folio)
+{
+	mte_clear_pages(folio_address(folio), folio_nr_pages(folio));
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index d84f12f20277..c63a077f50ca 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -92,7 +92,6 @@ static inline bool try_page_mte_tagging(struct page *page=
)
 	return false;
 }
=20
-void mte_clear_folio_tags(struct folio *folio);
 void mte_sync_tags(pte_t pte, unsigned int nr_pages);
 void mte_copy_page_tags(void *kto, const void *kfrom);
 void mte_thread_init_user(void);
@@ -122,9 +121,6 @@ static inline bool try_page_mte_tagging(struct page *pa=
ge)
 {
 	return false;
 }
-static inline void mte_clear_folio_tags(struct folio *folio)
-{
-}
 static inline void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 {
 }
diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index f39f1025a5e9..fef26b574106 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -37,11 +37,6 @@ DEFINE_STATIC_KEY_FALSE(mte_async_or_asymm_mode);
 EXPORT_SYMBOL_GPL(mte_async_or_asymm_mode);
 #endif
=20
-void mte_clear_folio_tags(struct folio *folio)
-{
-	mte_tag_highpages(folio_page(folio, 0), folio_nr_pages(folio), 0);
-}
-
 void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 {
 	struct page *page =3D pte_page(pte);
@@ -51,7 +46,7 @@ void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 	if (folio_test_hugetlb(folio)) {
 		/* A hugetlb folio is marked tagged as a whole, so clear every page */
 		if (folio_try_hugetlb_mte_tagging(folio)) {
-			mte_clear_folio_tags(folio);
+			mte_tag_folio(folio, 0);
 			folio_set_hugetlb_mte_tagged(folio);
 		}
=20
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index fc6d067b97ef..78020e1abaa8 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1065,7 +1065,7 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
 			 */
 			if (folio_test_hugetlb(folio)) {
 				if (folio_try_hugetlb_mte_tagging(folio))
-					mte_clear_folio_tags(folio);
+					mte_tag_folio(folio, 0);
 			} else {
 				try_page_mte_tagging(page);
 			}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e532ddb03963..f5e758d28b89 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1620,7 +1620,7 @@ static void sanitise_mte_tags(struct kvm *kvm, kvm_pf=
n_t pfn,
 	if (folio_test_hugetlb(folio)) {
 		/* A hugetlb folio is marked tagged as a whole, so clear every page */
 		if (folio_try_hugetlb_mte_tagging(folio)) {
-			mte_clear_folio_tags(folio);
+			mte_tag_folio(folio, 0);
 			folio_set_hugetlb_mte_tagged(folio);
 		}
 		return;

--=20
2.56.1.839.g22a8290db9-goog

