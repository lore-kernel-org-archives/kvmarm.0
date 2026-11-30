Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064596;
	b=f7HQvii7JvNAzcxx2emDILxwZT2TrodiPaegzXELTbMADbVEzgAEy10qHCZh0WxoqHUs
	 u9pVl+SxhFC5OIgr5HSFdezO20oNCTGe050pw4r0q2JFLuwnX1hYLWzys6BSTX/IPaNoF
	 WkWHt9Zy7/bMAW14e+FKrDCZSTYH/6Dv+1S55C+1Q+T11/rYzFoSfW28par4FjslkDm0p
	 Q21fUxiEnyLJRoem76mPg8urvIklETO41CoHuYzj75It8/EmIDaQOeAxf15gf2+vwUdV3
	 qHD8TuMfsSvn8wdY5/1WytyD73Vn4+IlNjIjq7Uj/vtO1EzaKhhHByuzBk1PU9Rkz6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
	b=n6y1qOC5r11uJSTCgrrRszZauOxJnYuSW1IBZVRf3G/yHq1dgbgfoTi7SJP+FXhDmNY8
	 lXNHMhYaPVo1KYDBrytWo798hZLGCPbZp0bemoDiW5cdrpxzUT5Qu9x351Ccei4Q697Nh
	 0HBphMd18FF+7en/wHoxbb8nm+LT5DVwUCsX+mDfPTjP9NwBMAk4wV0W87CYaY6byNTas
	 iUzLiN+VY/yCnolx5DkYBZMOT9d7LsPaYrR14C9yUXLxqWmJppG6bwwK+HfFadldYf9C2
	 9C6ehhTL8484VP8drFzxyXyTAzUr4TWM5RY153KiyLfc5yPzZSMDTEZC3DCvqckFffQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=QnHIHD8j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A13E606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 18:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A13E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=QnHIHD8j
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da564d9f2so13990032d50.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 10:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064594; cv=none;
        d=google.com; s=arc-20260327;
        b=oOGXRlvCWi0pF7lmzGn+I9AzvTjiyUPqyakVYh2WQGtIw7xCVEix3XAqU4zwRAuvEe
         LT+5z6h5Rp/AWE+lRjJAfxiuLCjOcWFZQPaboW38MvPAGzsSos1Kh/YmpVgKA0rIkPcX
         Yjbhk+2Q7Z2qcKPtV8zuuH7596qWokeGSMxN84VVXa5mJw+nlIsB4InMdN79xQUl7L9T
         FsxXQsXJXsXCkkt7RE0WhCdWVPjqIZNcRmyMRoSljAAHI/585pvxXHB0/WKamsGQ5LfN
         QYt6a2xhyYVgC+sMCU6+vBDm5MU4R5/FYq5IolL3r0qOGOuRbfPnjFft8awKCgrP4G7X
         ibOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        fh=uGOZvyrgn0IqdgrUDXnwyY5tIyvAr7ILrd/7Z0wlTM0=;
        b=GGPP2zo8p1w9wVzFiWNVmCetq42+N39Gao37+yrR6s8Eu5SodzgxV2a3JKnBJJX8xJ
         LO/NYOMMJiTh6gW/my3wlCFQPatPX4tQ4pNXo5OmVucL72LFb614iDwxkEsaBL6etg9a
         XiE8vJd8vAYQyog1Xcd9vzle8oyHtwf2HMAcpMnccHKOX3bbm5U7bZPH9Y5+EajwJdHG
         3ovHBzZCgTdBhFUcbxtnW8tzsEirKcaTPpvIdTpIm4JeqIViJRRcx6dWpk5PukDRu+Kk
         a8vNCfhPLzPnSuno6NQ1AUM8qyKEuK7DaGhFmZdIp1vb4PEFLpQpKBNbV1YNgjxtClwa
         CmKA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796064594; x=1796669394; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        b=QnHIHD8jxNkCyG7m6cctx0hgxv5XgsbdB6G+fKt3qSr6mHmHsdXLxV5txuSHe0QZMZ
         or21Cy8PdePvpvcPEABnxVA4yWHoG0PUpAO4+wpaEHTh9uoT/B+H5X2/191fLhyhsUW7
         CadPZQbzvOiu0CoupMHd8pDYURM6Sqejgrn5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064594; x=1796669394;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        b=mZ8+znsF7tizouSQVJZ2emjLhpZ1xAj9/uN8aGe2N/ZzH92qZBRpRIzCv4tNK3CDX7
         6dEX/qzObqornpxHo6jNpOFyH+g8oiHin1Z4L6SM55GB9PWW+m0NMmnUkWxo4xcpUh2F
         G8+fRD2SQmfrDAjTZYda69yzDosjABLGIgom/Evb/1cK8NLuBeis+NZMClQcag+Wr7AD
         qpPnrmea+KH+bPFud0Pyr/qzjdg7RvgG41LqaGkhEuakE3x0+XKcv6wYeUixzMEkeDaZ
         ddfIcwSQ9G8y7vrhZ87LpRuquT34UaBB7w1MsmOUGWIjhjiyDa7UzeVZASq/huuT+zUT
         6cOA==
X-Forwarded-Encrypted: i=1; AL+hErE24U2k06hfndulogoRdH6fvw6bTDELmBmBSlpMdJHCvij8jNYDFJcGv6XJ9lrO0x1NZHlwMyw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/+ASXhlMq7N6f+eJMP9wUuEnKyQ0bAhzSv67LDleMLatMkvfid
	djN1IxJioni+vtrUY6zfKJWxYU+PEy2sfizAcBdpr5u0OYw5aQf9v361m88CfewfdtDklgeIspz
	g7l/nM3c6JNEnHaMEzxcoDk+ouxNUnEFMhaQoHpeMhA==
X-Gm-Gg: AZFdTZerSBYeR3PW58g86VjQEuel+uVd4NZaqNONER4sGRB7Nj7xQPaE+wANcXci69t
	MggDZx/zLtZFmiRsErUSmvwvW5jZX1gDnedrf265dIjEwmgYggDr7uarrGtB6CpLeTmm5cQvCRq
	/8vGua3s5XsLq8l2mtgV+6a4+/gKbR/Eo3wAEDFeXk3gJpijAah6CqHBTjnOCWSfQPnaSB6YyVD
	gS7sbIvBqYT0j1FKwkRLFqf6gjPVdX/dwFYnrMw2U1p7NKNCwdpvH8wWcinB9qANQn8Lq49TrrI
	Ga6OkOhbGoaDf35LVnNf+Iu8cXcB+1JtXjomSD4vDbxg0pKGi58vfssDiBSbF7VcCzkqXLr7MK8
	kkTNgnobFrdKCWBNzhAznB7a1bW91ADRE86m2Qc/wVztX9H7gm2qEFaM+QQKjtOWcHmMx4dlhZ+
	oCfzWHiEq41xsZvb5OtYxV5aav6zxD6/h6wX9Jm8mz5KMMHf7sHQw8BcPLBXjs3l2gg+Di+TpUD
	y8ytU8iNfyLiXduAbNwStvyz9YX3B/iozpS
X-Received: by 2002:a05:690e:12c6:b0:67d:b4d7:6351 with SMTP id
 956f58d0204a3-67df44b86fbmr16345498d50.95.1796064594467; Mon, 30 Nov 2026
 10:49:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:49:53 -0800
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <86ik1exm5h.wl-maz@kernel.org>
References: <20261128-vgic-66-v1-1-42c9b298dd47@certik.com> <86ik1exm5h.wl-maz@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 30 Nov 2026 10:49:53 -0800
X-Gm-Features: Aa3M54rDwGRzAInxAhiQAv6xo5ZGhhZTfqsJbVRiQEzzQ5AE0LkrS-vz9_afrdA
Message-ID: <CAFaZ9eqn8egtLDD5L-ARiYyr=Buv_8ZzYdrobdTNt7g41H=EpQ@mail.gmail.com>
Subject: Re: [PATCH 6.6.y] KVM: arm64: vgic-v3: take an LPI reference in vgic_v3_save_pending_tables
To: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org, Qihang <q.h.hack.winter@gmail.com>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 05:30 PM, Marc Zyngier wrote:
> You need to add a lot more about the way you have massaged the
> original patch and why it actually workds, because there isn't any of
> this commit message that holds anymore.

Agreed. 6.6 has no lpi_xa, so the upstream text describes code that
isn't there. v2 will describe the list-based version and why it's
safe: the reference held across the unlocked guest accesses, and how
the next entry is picked up under lpi_list_lock before that reference
is dropped.

> Then this code was never exercised. Unfortunately, merging untested
> code in this area is probably just as bad than leaving the bug
> unpatched. You really want to at the very least perform a live
> migration of a guest and verify that it works.

Fair. Please drop this version. I'll only send v2 after live-migrating
a guest with an ITS and mapped LPIs on the patched 6.6 kernel, with the
pending tables saved and restored, and I'll say exactly what ran.

Thanks,
Dickson

On Mon, 30 Nov 2026 17:30:02 +0000, Marc Zyngier <maz@kernel.org> wrote:
> On Sat, 28 Nov 2026 18:28:30 +0000,
> Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org> wrote:
> >
> > From: Qihang <q.h.hack.winter@gmail.com>
> >
> > commit f5b8f203bfc07a5a257dff859e66d2c500f9f509 upstream.
> >
> > vgic_v3_save_pending_tables() iterates dist->lpi_xa using xa_for_each()
> > and dereferences the returned struct vgic_irq in the loop body without
> > holding a reference on the LPI.
> >
> > The xarray iterator only provides temporary RCU coverage while looking up
> > the current entry. That is not sufficient for this loop body, which reads
> > fields from struct vgic_irq and performs guest memory accesses before the
> > iteration completes.
> >
> > A concurrent path can trigger this race: the irqfd cached injection path
> > (vgic_its_inject_cached_translation) obtains a transient LPI reference
> > via vgic_its_check_cache() without holding kvm->lock, vcpu->mutex,
> > config_lock, or its_lock. If guest ITS DISCARD then drops the cache and
> > ITE references under its_lock, the transient inject reference may become
> > the final one. When vgic_put_irq() drops it, the LPI is erased from
> > lpi_xa and freed via kfree_rcu(). Meanwhile, vgic_v3_save_pending_tables()
> > may still hold a stale pointer obtained from the xarray iterator and
> > dereference it after the RCU grace period completes.
> >
> > Fix this by re-fetching each iterated LPI via vgic_get_irq(), which takes
> > a stable reference, and dropping it with vgic_put_irq() on all paths.
> > This matches the pattern already used by other lpi_xa iterators in the
> > vgic ITS code.
> >
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Qihang <q.h.hack.winter@gmail.com>
> > Reviewed-by: Marc Zyngier <maz@kernel.org>
> > Link: https://patch.msgid.link/20260807025534.34125-1-q.h.hack.winter@gmail.com
> > Signed-off-by: Oliver Upton <oupton@kernel.org>
> > [ adapted to 6.6.y: pin each LPI under the list lock before use ]
> > Signed-off-by: Dickson Wu <dickson.wu@certik.com>
>
> You need to add a lot more about the way you have massaged the
> original patch and why it actually workds, because there isn't any of
> this commit message that holds anymore.
>
> > ---
> > This one never made it to 6.6.y. 6.12.y got it as 4000462866bc, but
> > 6.6 still keeps LPIs on lpi_list_head rather than the lpi_xa xarray,
> > so the upstream patch doesn't apply. The backport takes a reference on
> > each LPI under lpi_list_lock, drops the lock for the guest memory
> > accesses, then retakes it to step to the next entry and drop the
> > reference with __vgic_put_lpi_locked(). That's the same idea as
> > upstream's vgic_get_irq()/vgic_put_irq() pairing.
> >
> > Tested on 6.6 (e2bb30811e06): arm64 W=1 build of vgic-v3.o, base vs
> > patched, no new warnings. Both kernels booted under QEMU TCG with KVM
> > initialized. The KVM vgic_init selftest fails the same way on both at
> > memslot deletion, so it doesn't cover this path, and I didn't hit the
> > race itself. Build and boot only.
>
> Then this code was never exercised. Unfortunately, merging untested
> code in this area is probably just as bad than leaving the bug
> unpatched. You really want to at the very least perform a live
> migration of a guest and verify that it works.
>
> Thanks,
>
> 	M.
>
> --
> Without deviation from the norm, progress is not possible.
