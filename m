Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170417;
	b=G9R/NKLcmsgiCC0sIl7z30UGYcX7MTX7DH6F+1afb/lcUbhs8tV2DdgzUdaVLwLNzjFV
	 QBppbPIq8KPD0DeF61KQdclejDOdrmRM2SsOjXSREGZNDXOxC2pcUKDoLF2PY6XD/4c2H
	 5tpN9ro6oji+ijhMmEDNSQfL2Z5ODSc3/gSsTFIwTJUVg3itBWR4Sy4Xm5+/8TmMFdjZ8
	 20OstQEZIFr+VbLe7QEZ3GO1/j8OmXftuyVcu4Ncl7WrgG/HN8xBheiPeitr0H1zeY2me
	 o5bCkZnl5Ety1BzwxrIOb3RCvXvkdm6CTyqlVpSCp+QogVjEM8qgs/2p2b4u/b59Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
	b=IeWsEvhs8uUVCL1EZRxez4JXP7XhLDPlZgVNLgcQIKf8bn/Sl7Dm+QKAKenxNz0yt/Lr
	 w4Oz1TSk8IUWSJDcIuTtVioSAxK4QgCRX0FeC0qtf6T3vWCbUUoo0SCOL7vdgeTqT1Qfi
	 4/QNy6RTkxPyPoE8TAoGOdHmlZScBSNhgswaOEC1jLvsO7qyXqQMeUtPBK/sydDfIOI/B
	 zeHJ+KzeDn4rJPkboss2ub53xxGMl6xY9aKbnVR2xdILxHhMXFOr/opexWgePgxZTMi7y
	 gcKgqBkZ1CAqx2Ru3A8jubPbgscuP4RGc+41T1i8Tl59WnkyrJyno56jHaTCVNMA3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=doH6jrVx;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5C6606A327
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 00:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=doH6jrVx
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c7f887ac6bso20815378b6e.3
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 16:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170416; x=1796775216; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=doH6jrVxQjDAfIXuJuaqWOHWyDmMyaQxuVOyBsXHE+0XIMWpYIwelfRIpveCYJ1Kao
         trhWasYErca6W9LEkQdJyIP6gNxrEjjFP7WxbS3v81F44ctlPBavjmEy7U9mqXB5TynY
         4Iag5CzsAsNd165cShWTjYcqdJfkX75NSqTj9+FFRMI7541j3NpvZcZUh1kXuMMdhpzk
         IVZi847xhkJeTJunJJ2RmrjfGjeWW6WJy8S2bKLVvn8UeNEl27ulKBL+wN4QssvbYoqD
         ZCvUJqwUCAATeUp3wT6NqvxbgLN2NsO1uOxedrsPgbanz+EUUjataK7we9hLo7pfL9/5
         xWRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170416; x=1796775216;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=Nibu+mZsodDG6sYfuLAsz2q6MX43YM4i6lx87GkZ4bzwOGxWij7xH3MxFNB9XnalPm
         7KBdYigxX2Jp0rB0ULU2icXB7ShQVlrjXbp5hBlveYHvUu880B1Jb5xe9n+ojgsABvVA
         j/+gLv0/oxfEWt3PCZ55pjIeg01aJ9p3yAuHKl3s9SDptMF5cDrcEeZPn/cdM7L0ovvD
         5IaY7VxC+0kHk/ZGUG8dIoIW8OseitAYjYmWZ2qywgkFbrw/6H92dwv4vjC+tbZ/IVwW
         FgICCPDc7TgqE9Wm/W1ZmiWAf0vcZTOk4/iiem0BtdYD2xpOhD1+Xxjoa6iouEg7auW9
         Dwfg==
X-Forwarded-Encrypted: i=1; AL+hErFigcI3czFq50bazbtzSH79gMSEzveLG13JJA5tswzznlyZbItdJaLs8ysGvtViOPWscAMPAdk=@lists.linux.dev
X-Gm-Message-State: APuU4Z9LJKK0IKNWyliuL8YzFHYjOPyHXdZOLVqD9r2tSjhgXU9X0Efz
	XnmUK41PNlRIqSOofwQ3+KVgZP/jFYNZwNasZeT/ooAW2fDvC1DoR8d3f1r23ALIMpouReirJpA
	0oXXelhBJzD0AQNBcvgSzC5gtNg==
X-Received: from ilben14-n1.prod.google.com ([2002:a05:6e02:510e:10b0:516:ba98:55b6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:319b:b0:4f5:eaac:5173 with SMTP id 5614622812f47-57a0b84fa3dmr35022035b6e.57.1796170415520;
 Tue, 01 Dec 2026 16:13:35 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:33 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-1-coltonlewis@google.com>
Subject: [PATCH v3 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When kvm_pgtable_stage2_unmap_tracked() is called with a size smaller
than a tracked block mapping (such as from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block),
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table while kvm_remove_guest_s2_mappings() leaves its stale
tracking entry behind in guest_s2_mappings.

Patch 1 checks nested_start in the shadow page table with
kvm_pgtable_get_leaf() on partial overlaps in
kvm_remove_guest_s2_mappings() and removes the tracking entry once no
valid PTE or child table remains at its tracked granule size, leaving
compute_tlb_inval_range() untouched so this series is independent of
Marc's sub-page TTL fix [1].

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog

