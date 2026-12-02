Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207358;
	b=BDBtPoi+iXbfJwe4LYFVc8mLVHoI3rrYxu/stdV1sjOe9GV4UkgX+qtg5O47JCIVsA2b
	 sbhR4RgJHjAz+ikt8YVqtPXGMhoj96QR1hISr/j/O2ihTVA5Sa5FH275HoQY6A6f3UrAk
	 1vCmhqs1BhceEIxgCmCS3VOSUxiKbE6gINS9aKKQ0FmwKartEbZ/o0Ys3ZzqEYIxipL7R
	 xWIcQze47vXJ68YwNzEvx0vlj+jGtpqWq3UN4IUf46OX0E1jdTSCmYU3JxeCD0ejiU3mF
	 L4CYRp5R45cT8/x4QA3tFEdphYZbhg62Z5Wy/0SZqcAgI47y3CKDr34aurYVnCuZ+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rEdraa+5r0SuVSPt35CK5AhLJ4xkpTpb4qwRVRaazd4=;
	b=tWNZfBAa5jyElan2Bxvb5IZbH63XfUDTCAVW4kcshOlj4XF+m585OBfyaIBBxU+xm2hT
	 OMwcrx+ohAKXE5aATBPklQYsEqQ4p6mgQaR4JCoJUZgDx0ZxDCa2ZKqbzt3mDdHlh9dkH
	 iag+9lOL0UTE1O5gQ7Y5TvpCaQ6/qvfRcIsoHSEudKd58fp6PH2xnocQLxmJYrf64CApC
	 D8+lF7egWYFWHYW0Cl9et3t2jH3Y2iTVeJXDhNLBQjb+mgeSS6+3tmi2jWdj8tYhL4Y1b
	 7geekaq1t/kWgnMLLtlxEGlZZ5BUzOZ/hYrvwIzs3InpDgob0xTuq/fZucnrQy7dmwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FaEZXmb8;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0EA606A32A
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0EA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FaEZXmb8
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so16287908a12.2
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207356; x=1796812156; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rEdraa+5r0SuVSPt35CK5AhLJ4xkpTpb4qwRVRaazd4=;
        b=FaEZXmb8Pt+gMP2PsHusFaPXL7sEcx0t7BV6DMpCzNvBWfLOER7yzSppt3OIalYLUR
         MSMeUE6W8Zji7r/HtxCN3mARjqyGWSv+cMP4ACeEuB2wnp3B5wu0V6HX00Ww9nW/LuUs
         S4/rEx1u9faN5tGgEcJcua8TPz3ko+Ox0bnYBRRmmoe7228+75XWYIGOfJFF+D/df8Te
         amL+EqlqM0TM3OgNpJfi0MJzr6Xo71b7fTV/lsYsyQcji0voihRrIUFEYhGB6+8gWc+r
         lIpdI6cBosjngOLl9r/gbHUaJZFDw2Oij4AmUiosYtQTK9Q5OUffB5MDZJwzDskOyHW9
         QYUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207356; x=1796812156;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rEdraa+5r0SuVSPt35CK5AhLJ4xkpTpb4qwRVRaazd4=;
        b=hS3zORWEvOJHO1Hazwgl33GifYUR53O7zLrIc6XN4PRsnV3hshQJmzE3ofs5OaWYsm
         HkPBa4jJ8EhyZaUhUuoc0c+RCO1OEFARw23PjWLspOwwN/Z9+aGd7x08uIsSvY5FDDXc
         UaJB33OtlVh2p8jFCHS9qIsRZCGjRWnQPhwmk7thvl14qqhk9OlXP2pZpqHOA9iEIo6S
         u40pfKszrkw7lVkQG7DnTPpi8AUhMB5xoedpuHHSV9F85zOT564pjbpDOILy6/N1NOWk
         m0TOPemwbxFbWyWT6slMgiu29hhrLQ1GafB3QTuXWb+4dPzv5pztxFYPT7Ms6LP6ZY3L
         I70A==
X-Forwarded-Encrypted: i=1; AL+hErFvuIfvbujyKJn7aB69hDjMaFrQmGw7u5AGXt5XDo0oJR4xCPQN5RQJM6iI4eB/7IMpOsRxVrQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8JATkYpVr5O8//ixx9/7aq98ozFov5JqUjzkYXImul48kLwiLj
	aoD6A2mpcgydwCmZ/5MlYFt53jOWc/49TYCZbLAXH58bn2jHjS0eaLlwRfm76KAlBLX9VQ6y4Mg
	+S1GhSg==
X-Gm-Gg: AZFdTZfDZOOTUC57EmNnhX4jiwxkVcO6sP2hxurTuwvb1w6Qf8nDWMX9E7wyLFWmk6F
	LWL4CggsielOix8Q66rB9TbWY6BpSH1sY9gvvGtXGdOOk/PReRW1qYtdYb3B2txBPCUAwZH73AX
	I8EVz0NuzhrX5Vqa/boDsRru5C3wsgf+3r4qJDX3XUWkl+fRbLjXD+bqZdBGG4r3fk7btnM0Y3V
	ZQt6MXT7uFqNI6lAFfejdIxLgo4ZgJECniYqkX8A4ytxpXmKlkSpmrIK7ORHy0CgoUarD0J0KG7
	OeC6yZNYVKSXWIdiiwxNVynUmDuLwJ96vGwMewaRuLLV+FNEoI+t+XZV9zCJBB/Huat6rRoneVf
	/Jnv7jPpYlFKNOPDaIckPuGZ2/w2rE31TYPIsfjwZbgAKccjWrCQUM+EftumJeMVWDzcFFcp3Mj
	yFLQkH/PLkeJpDk3G6wPYmXcYVboNngUB7mc3KXhUcqKMyiShTDnMxRwbzGdsvmt57OmlCb7vhc
	LxVfa8ikr1vr9oiGdxbo5+hYdMkfKbGTSHoOu8gX2+UPgxNQvQQ71R5UbSNI0azfWU9+lRB2u6n
	nXdqYlrKfw8w5e1VZwL6lE0FoGZ/MbmLL3Pdqneixn+gzmfoHl6cxd7EoR+VrraPi2+C+yT2j4B
	buCFAk5VrAnQMlBsPwpiuN7q5QMwCQxRKkWx7DUn1cQ==
X-Received: by 2002:a05:6402:617:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bb7b26d542mr10495679a12.11.1796207355620;
        Wed, 02 Dec 2026 02:29:15 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm16598014a12.5.2026.12.02.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:15 -0800 (PST)
Date: Wed, 2 Dec 2026 10:29:11 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: maz@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, qperret@google.com, weilin.chang@arm.com,
	Keir Fraser <keirf@google.com>
Subject: Re: [PATCH v5 01/25] KVM: arm64: Prefault host stage-2 entries on
 block split
Message-ID: <aw_y908RvlnWvitt@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <20261130155710.2371874-2-vdonnefort@google.com>
 <aw54llFXNzDrtnTP@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw54llFXNzDrtnTP@kernel.org>

On Mon, Nov 30, 2026 at 11:34:46PM -0800, Oliver Upton wrote:
> Hi Vincent,
> 
> On Mon, Nov 30, 2026 at 03:56:45PM +0000, Vincent Donnefort wrote:
> > +	pa = ALIGN_DOWN(ctx->addr, kvm_granule_size(ctx->level));
> > +	for (i = 0; i < PTRS_PER_PTE; ++i, ++ptep, pa += kvm_granule_size(ctx->level + 1)) {
> > +		kvm_pte_t pte = kvm_init_valid_leaf_pte(pa, block_pte, ctx->level + 1);
> > +
> > +		/*
> > +		 * Skip ptes in the range being modified by the caller if we're
> > +		 * installing last level entries. Otherwise, we need to
> > +		 * temporarily put in a valid mapping to make sure the
> > +		 * prefaulting logic is triggered on the next
> > +		 * stage2_map_walk_leaf(). This adds an unnecessary TLBI as
> > +		 * we'll presumably re-break the freshly installed block, but
> > +		 * that should happen very infrequently.
> > +		 */
> > +		if ((ctx->level < (KVM_PGTABLE_LAST_LEVEL - 1)) ||
> > +		    (pa < ctx->addr) || (pa >= ctx->end)) {
> > +			*ptep = pte;
> > +			if (counted)
> > +				ctx->mm_ops->get_page(ptep);
> > +		}
> 
> So the aim of doing a custom split function rather than reusing
> kvm_pgtable_stage2_split() is eliding the temporary mappings? I'd
> rather we have a single implementation of "replace block with fully
> mapped table".
> 
> Thanks,
> Oliver

Alright, let me try something. I should be able to reuse most of
kvm_pgtable_stage2_split(). 

-- 
Vincent

> 
> > +	}
> > +}
> > +
> >  static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
> >  				struct stage2_map_data *data)
> >  {
> >  	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
> > +	struct kvm_pgtable *pgt = data->mmu->pgt;
> >  	kvm_pte_t *childp, new;
> >  	int ret;
> >  
> > @@ -1053,6 +1095,9 @@ static int stage2_map_walk_leaf(const struct kvm_pgtable_visit_ctx *ctx,
> >  	if (!childp)
> >  		return -ENOMEM;
> >  
> > +	if (pgt->flags & KVM_PGTABLE_S2_IDMAP)
> > +		stage2_map_prefault_idmap(ctx, childp);
> > +
> >  	if (!stage2_try_break_pte(ctx, data->mmu)) {
> >  		mm_ops->put_page(childp);
> >  		return -EAGAIN;
> > @@ -1151,6 +1196,7 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
> >  		return -EINVAL;
> >  
> >  	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
> > +	dsb(ishst);
> >  	return ret;
> >  }
> >  
> > -- 
> > 2.56.1.839.g22a8290db9-goog
> > 
> > 
