Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136997;
	b=Xl2T9ZBAbBAOhmAyhbnusbWLGVPwkuM89NQ16KsjclZy6jfuGhZGINFy0x6dFGGb177H
	 ATzScXbSLuAQgPN06oFry1Z8ni2qkBiL0xFUaL4by8u1djwfZKAkPkTT3dzZjV9SU54s3
	 AXoIkiK0jIBG4MsTbn5GsesJrOr6fntNZyNFPU1UBH0I7ghoM2JKrvMri4txclvLta+aN
	 ZSimf15K/3iuyyYVXHvaWg8SdSomVLuBHGQcfhCLRDVfrJa2pYIayxhXmQcPcaiaxbxb+
	 hfgb0+np35MzpCgkvqsncivj+uuY+alSELwZuIKDBPiKSrwL0ruqZeed+rhlAYUs3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
	b=lxT/TnMnKAFkZExxWCkPnLWNHIzjxNiH58F3lVDgFdL4f+3YXBw7EoUvfjoVSXDtnOnI
	 heYnbLws6gUoumrEZ4xQ79TbgqqPIpq4m7GfYidqwmQKZBdlGKG660V8WNCgWPfAQ2saL
	 jr+ENzupTvZBWREoWSIZZaG/C1N5s1o7JFnmJ1PWEwX5jfE9BOoBuw2Kefi44x03qkCBZ
	 qUn6Xm1BAUdJlqsrPAJcmwKWMvw26YQcpcI0Zjo1tMUQjGnZwkh3x78YM46JHNDtvH9Nb
	 qL+rhiVbfLFZDrWkt5eCJMk+IrZr4ziPwpXMthT0mGwt2CbH2uQSHYxQIPSK7zyyCww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gcpoVBkM;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66E0606A322
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 14:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gcpoVBkM
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c41dae9db9dso291357066b.2
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 06:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136995; x=1796741795; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
        b=gcpoVBkMFwRi1uk6HERSjainZP4RgHBlZBF0TdP6V1tGvb8wTxH5auAdxOcSRVl1K+
         EQyIsf2vvNolBxyBsfk7+31eT/4d/Z1EWUzsIyiXDfCMBpryB5RehZ7bUpoQfIcQ2LXU
         ocmi+jWd66eXdyErM/cAxi/1gZN8j6CpqZ0zFoqjvUVAvl6pL+hBt5gN0mLj6eulEL60
         FOcOT6DywuPOHfbiv/Qlmcm4B6jTh8KEOrL7K6VFnoNQrXzUegrFN9rCVYbpqHg4Rj+G
         //djCvFXjxwcdnU/qMfTGspx2HVNZQeGkBkFKuMzw13EpQ8cdvwXFTpgMnPdcZ5cI/jt
         bgMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136995; x=1796741795;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geFsewKfe0r+6SFd29yJ+Ldih1T8UDFOzcyuGULaIc8=;
        b=YabQlrViTORAe3Hpyd92kOlfZ0d87J39gdZZIYl7l37T00FEO5eQIwFJY4bJsloBP1
         /RZBJKXKGdyI3C1+vUteOerrAj5fAFXF0e/EKiimtG1k+XJAV2hkYrep0AEtWdjddAEE
         kxMGnCGdntqCpRABffaZ/mndpA2+HsqTfR0PovGVYmUEafbnwuiZ5DjUemePrrt4xUrZ
         ysjlCStznIvC1Wi6lFgGcrUGa9H7iJpJ6XBQQnr4PFzozFUdxkVfPwSbWsNegLe1a6mE
         6V+BLS7ldE8ZkiMGQgN2mPrP34MC0h/oTznJOAjYZosxGolRzSyhxELmutA3kl7GOCYj
         3KIw==
X-Forwarded-Encrypted: i=1; AL+hErEtNNAJiUmN09uK/syXVODVH8DbXFwQmpQrPrutWo/GafUcsXIAbDkkqe/BR4Wl4Mv1rh5KJVk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/W7WXQacOs1Sy+GzVt3Wh0czit7gbp2wceGb3ke1QNS7W3TelR
	K+nCI/61isebdFQ+1IMcxgH5WzL1kQjWlmW7Dd+eDfQnKWAhMyjZy/tjVJdtiv3Cyw9ZcfOmTVX
	BbA==
X-Received: from ejzp8.prod.google.com ([2002:a17:906:b208:b0:c50:516e:e261])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:365a:b0:c46:50c6:f737
 with SMTP id a640c23a62f3a-c513a88d971mr2406488566b.31.1796136994880; Tue, 01
 Dec 2026 06:56:34 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:22 +0100
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABfgDmsC/0XMSw6DIBSF4a2QOy4JFx+tbKVxAHKpJFUpUNPEu
 PcSHTj8T3K+DRJFTwkU2yDS6pNf5hJ4YzCMen4R97Y0SCFblAL5lIkHXfaR3oFi4ta1xnbN3eg
 GodxCJOd/B/nsz470+RY5n+MFK3awKLuL1cFzJx9N0WqH2qr1UI1OxIdlmnxWTKCk2gwCqaqg3 /c/wTORWMYAAAA=
X-Change-Id: 20261201-mte-page-helpers-df6bd957ba51
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
Subject: [PATCH 0/3] Introduce MTE page tagging helper APIs
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on my previous rework of the page tagging API [1])

This series aims to provide ergonomic wrappers of the MTE page tagging
interface, less errorprone for callers. It is a pure refactor leveraging
the newly introduced interface and decoupled from that series to avoid
interfering with it. By the end, the legacy mte_[zero_]clear_page_tags()
is removed.

[1]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (3):
      arm64: Introduce mte_tag_[clear_]highpage[s]()
      arm64: Introduce mte_tag_[clear_]folio()
      arm64: Remove mte_clear_page_tags()

 arch/arm64/include/asm/mte-tagging.h | 52 ++++++++++++++++++++++++++++++++=
++--
 arch/arm64/include/asm/mte.h         |  4 ---
 arch/arm64/kernel/cpufeature.c       |  2 +-
 arch/arm64/kernel/mte.c              | 12 ++-------
 arch/arm64/kvm/guest.c               |  4 +--
 arch/arm64/kvm/mmu.c                 |  4 +--
 arch/arm64/mm/fault.c                |  4 +--
 7 files changed, 59 insertions(+), 23 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261201-mte-page-helpers-df6bd957ba51
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

