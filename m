Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771036;
	b=y/wAte4fVRq7l1Db6a8x2WGm8Erm0E/xk/TswqYx3yZnFoH5+6nwC1fsH4v8MZlhbvuo
	 /x5bHODXU0pbR0wZRipZlRnKe6bIa6RWvWhtZf46ySOM6MmGsWoW74l76uX7YQqRGhJHJ
	 lTfJ8c9Fc87ARThshupnm/XiLNNeuL3wNyz0CUJlCnp+p0M0gcY+5y01JRJDiwvvZS++Q
	 MZ7Vef33bnA0l65WsWYeAaw/LetjTJ89lYvcosg+u1rq/CclZwHe+FlhNgxpmOdIZYiAz
	 EALrnBfAThyj0SP4SGNxqhaQLEpCZdQCGxfWcuZbU7I8AiCGNTir1+6ZYV+fyoE485A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
	b=MyQV+RkNsQN7YMEo/0nKC2CSjgG7nwRipjC2cZV/kJFrMUHaDTt9dUav6g1eH71T+BYZ
	 jD6ywnCBmbHQX13iw6viOL0kLef9VYNYj+NoUdiYhmtEPVMHhH8YR2OsyiMJzFQau4cwH
	 JUpZXR8g/W76dE+blvI1L9t0e+dhjHJTAkH72Tp5YMwHPfTdVhRyRoEXAQabtzFMgSqS7
	 //sj/jaaBzFVgYCpMyl7KwvMbxf2t0+nop5Az2Po7347sojh4skA+LEB9bjBy5hWMr9Wb
	 wgdo3BQ1krypVlxo0CLhAElUlVctWVDXsM997MuG/qFwib43WN8z/ZZyz2+Dz3lTTqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TmfFmaPu;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACCF606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 23:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TmfFmaPu
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5727b04b81eso144974b6e.3
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 15:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771034; x=1797375834; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
        b=TmfFmaPueVSG+eIdGVuKeCEmaqVbLaqSNmZLCSbBGwo27WNSRlShdZTSNHosr9T3ER
         ly8x1fLlJK5cRVAcSTTFDUUJUslcb3V/UA8A0LNwCl9PDiNU4vRWnD2QfQmXxO/p5ztX
         znn9HZl0NV1491iJ3kmE6MNwaU0k2uzusjVEi7UMe+FLknRACLsHqTbDFFGXlgeRGWL+
         Brl79hNhiuFL7ipEgZGoRUIQZ4wZsuh432hUMAX0QIOqQHoRTTA2ryI2/xOuA9ohCpBq
         SCaPBlcksgc26P+DADddYJXMJZjwpBWVNaZcqGvw+9KEX317wRxK0gWYL3rau5tJGnAZ
         E9WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771034; x=1797375834;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
        b=r0mxr/Oq/HlwDX6/sBlB4JnH68N0YDMClO87LJgycDaW9V3y/MJVu4QfMih3Nvm9mK
         PaDWW4ju3Fs5278Y6EAirELtWEIjcsyyLWCiRamvgttPTSEGyC+1u92zkiGFwpRgLkRA
         wWehpw190UtsFEcN3zUbcnm1y0cGqJs0krecQ9TEr8nWpFVdNsEUIDtQUug3yr+Qqjzn
         ok1TTEB2PLIvxLg3Ui5TvOjwkQWiCtQOJNW0c9Sd8Wn+4bQCRuih78w2EviDtuoAe09Z
         6EOYBJ/GkZ59FNj/lEOmhN9v5g9G3foOY8eYFT+Nr9Nu6T7Re+u5jnkvBHF9ZLKzg+Yk
         YDBw==
X-Forwarded-Encrypted: i=1; AL+hErG5eDyG2BP1Mp3CRQbugSJGGkfDnhS5JIYn99sWQ7z5lbYAa7bHRLmmtl5AerIYnG8eV7Cjs0Q=@lists.linux.dev
X-Gm-Message-State: APuU4Z+I2Om07e6S7ocCBcNQacbajla6QAPukAXLk+OTXGhiP4P9cCP2
	GkAs5Cp1l55TAxHXWbTqbUFRlvQUyhq5NOo627jP+QJsEfWf5J+NI3itRwQEZRgL9K53xBqDcgZ
	6cJMcWBNSQpnPXD9uvHnzAi9SDQ==
X-Received: from jabel20.prod.google.com ([2002:a05:6638:4d94:b0:621:f7de:54e6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1585:b0:567:f784:f939 with SMTP id 5614622812f47-57f93f6401cmr612127b6e.51.1796771034262;
 Tue, 08 Dec 2026 15:03:54 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:51 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-1-coltonlewis@google.com>
Subject: [PATCH v4 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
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
valid PTE or child table remains at its tracked granule size. This
applies cleanly on top of kvmarm/fixes (including commit 8980b5ce5824
("KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size") [1]).

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v3:
- Patch 1: Pick up Reviewed-by from Wei-Lin Chang.
- Patch 2: Query only mapping->nested.start instead of the full range
  [nested.start, nested.last] in guest_s2_mapping_exists() to skip
  entries that start later (Wei-Lin Chang).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
Link to v3: https://lore.kernel.org/r/20261202001335.2306714-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog

