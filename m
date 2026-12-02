Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170361;
	b=f1vkfPovx4356afDR3obaFsj7aN8VBBhoJgRFiS/xj5dTSxI7o4BI/2l3jfs1vEHaci5
	 nmeHzW2zUJO4WXou90nCK+fSSayYAnrtwKj3ljPcrOirKH4284l1/+FNuvHKxxU3gLn7k
	 QhRVw6jeRZxkvxppXKZsUhQFRQEqPMBhMhkZ7HP3Bzx/4poBvxkK4/l+sRwEwsYgZ1vl2
	 ibT9ifMF6Dg1fkeuDS13gnvydx4SP96WVDcHY9xgygOaIneOmc4U8KwOg/CemyriLetM0
	 AJHEbFowvRR4CR8lR+2u2JbzXMF5X/JRNnDdZY0qdxF/mVq+QhkndW6QQLLmLn6JRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
	b=uECNcpl0ecDhGAUHRgPEgS9HHU9N7WF+TtKDzHxomVjOurAGjT4CO6qD94O1m2mYW5U4
	 0rSsHi+3M7F15pMk1xVZlLfxNtqtcuvb61beh/H7LmZyAxDutPD5Av6vXPMnUe2zuxQ/r
	 LcZaOenFpjtRh0Pf3+XvxSHSi+mu8IicDSPB47v6IwNs9HaJFAW+K2Bg3IzMcOxoeOgWR
	 xvMwexdxD6hBXjQ5x0GEAWgGnzA74r7dwgKMzw2k/gl2GSdWNkMTfe42YeIj+xHFSfilw
	 rDGPSLKNItGGiKhtyFJrZhfVP2Pi6gHBdJX0y9x2IBZUUOtioEGpqP/XL0KQm1kf6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QIyOagrj;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCD0606A31A
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 00:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QIyOagrj
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c55ba309c2so14259478b6e.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 16:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170360; x=1796775160; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
        b=QIyOagrjuw1VXMPBeHQ1nSwT3Sf2FIMx3ANtx+ktt3qw4YIOcEckhhXhuvstFKJ99h
         TdHBveZ5OzDRNaqxG8P/7f328QCaHmIf9++6LOabqeguPa3j6pqSpfVHJQQ5enZb6r0T
         aRSAbnljeLt4M0dDnSjOSor922P3kCWsY8d972EyQw9yCkagxTk24Wg5RYsHp3pYfauq
         9VPb/oodQZ+qbiAbjE50wt2LXUHQ9H5UVIeMpG7R7ZKqTPtypvh611wR2XvYLS/h5tRX
         ofr6QJ08ibnr8WBtbWftccA0UszBOpLJeClG0h6CV2D+gdM5QKVzcFh3Kaph4/NcG+3H
         pvqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170360; x=1796775160;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dn+8X4MUNSGVIP4XX/nDhMIjgeILxPHtfyQry+puaFs=;
        b=d6KmqmLYK1lMWzS6JDStKxonsfClDLqmbStKj6MMegEjnP3onxcQF0RmQzRJUUYE0F
         VINHPEG8v0oXZbB6OUskHobL7C3Lj79weSLKwwDrIQCbDiBa4/Te9mORvvfiBAptAusR
         X/CKaZdbZnm4lFVPbxOkMrNsl5luEsp2tGMveSMCnhkCT0eRAh1B19KUQ3pkcRwsG6PY
         L4TBkdubDWMnhUfJoUNrqqjAGExeTyQoroOJOb45ZdiqpMfzopbM6gn28PPoIPfWOQU4
         GQ0zt+JPM3KN4yJfb4Qw1CSnlwHGVYSAUubJ1wojaK3rMneMMg1Hrrdj5RM6XuvJW7Ov
         iABA==
X-Forwarded-Encrypted: i=1; AL+hErGNlxXOj3YPJ6xalkhSB2sbyLUjWZZjIHyiwZ5ELjhWeRfocsQM9MEps6RYKehte8k8w3i2yfA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9mVP4sV5Ni/taRe2Fa+YuMh3gT4vU1jArLXmvcYLvj4t3StBdl
	NskU9oiy+TK3pi0/d2PcNC0fdWaLejeITSPqSrTsru8qrL6OcLFnPuhUGR3a5GIE3uoPDxHsgnC
	3aS8U/ZRI08fiHSkpOs0Ol3cbaw==
X-Received: from iocow25-n1.prod.google.com ([2002:a05:6602:c5d9:10b0:9e9:eb8f:d448])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:244e:b0:53b:87e5:8c95 with SMTP id 5614622812f47-57a0ba52c9fmr37135189b6e.37.1796170359821;
 Tue, 01 Dec 2026 16:12:39 -0800 (PST)
Date: Wed,  2 Dec 2026 00:10:52 +0000
In-Reply-To: <n4ii5ih6szqxjklqxbqzun3bjd4saku3aqqvhq4wf4kq3dipoo@3r2j3exwocw5>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261123232647.3733149-1-coltonlewis@google.com>
 <20261123232647.3733149-2-coltonlewis@google.com> <867bi2z87n.wl-maz@kernel.org>
 <20261124202215.3731849-1-coltonlewis@google.com> <87a4my7yhg.wl-maz@kernel.org>
 <20261124221616.4155034-1-coltonlewis@google.com> <n4ii5ih6szqxjklqxbqzun3bjd4saku3aqqvhq4wf4kq3dipoo@3r2j3exwocw5>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001239.2291312-1-coltonlewis@google.com>
Subject: Re: [PATCH v2 1/2] KVM: arm64: nv: Discard undersized TTL hints in compute_tlb_inval_range()
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>, Marc Zyngier <maz@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Dan Carpenter <dan@pereq.eu>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 09:56:18 +0000,
Wei-Lin Chang <weilin.chang@arm.com> wrote:
> For the other option, how can we recognize when a tracking entry can be
> safely removed?
> i.e. No more shadow mapping in the tracked nipa range.
>
> We don't even know for certain what shadow mappings exist in the first
> place.

Every tracked range [nested_start, nested_start + map_size - 1] is
aligned to a single host stage-2 granule size (PAGE_SIZE, PMD_SIZE, or
PUD_SIZE), so it corresponds to one PTE slot in mmu->pgt at the level
matching map_size.

Under write_lock(&kvm->mmu_lock) after kvm_pgtable_stage2_unmap(), a
single kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0)
shows whether anything remains under that slot:

- !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size: the PTE
  at (or above) that level is invalid, so neither a block mapping nor a
  child table exists anywhere in the tracked range. Safe to remove.
- kvm_granule_size(level) < map_size: a child table is still linked
  there (for example page mappings under dirty logging or partial
  -EAGAIN mappings), so sibling entries may remain live. Keep the
  tracking entry.
- kvm_pte_valid(pte): a live mapping still covers nested_start. Keep it.

Because stage2_unmap_walker() unlinks an empty child table in
KVM_PGTABLE_WALK_TABLE_POST, that child table also reaches the first
case once all of its leaf mappings are unmapped.

I will send v3 with this check shortly.
