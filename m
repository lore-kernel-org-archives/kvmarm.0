Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999474;
	b=usO1IoopzTfnXjk0AOBnZcTQcKg5Ho6oiyE9DeTg4yFw2u2buj7fXP8EP8yqps99qAV3
	 SPN9zVmMC6IAPn3H9Cj9MhI6Nv3CvWX7s5TyEWJYdZvuqTkL6v54qoOKCLdaG4JwFUK0j
	 BaM2UznMeKhvmZrjeONSlQfIriZ/t9a+itdVS8sLt60Yfx9NxHHfM3Eobm/adWWGZxWPI
	 fuF+ZjGPms1M2BlvGT5du71j4Cx2y7XhavxCtTW/hCj1hJHk6nIF3V2QI1D47U06k4K79
	 yvkhGsbS5DUOK27KyER2Rb+cg5825JU+dfgY14Ap2oilqvE8JrDhPtdhejBQ2ahHOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BYgAEA2KiAWNJNX/DzGLMfQA7C5eD/tVsvtN9vYFB88=;
	b=tifWFH5ECxAQbgx8/JAnwIHoi1V5G8Opr49zUwzF67pxu9Xz69Zw/HzHZ+QJOhntYgmD
	 MVReS3GBr4VbiZJC6BEiqk1YqeU9cW6k2/E3sBxm+Fo+OBwulYT8LP9SKeb6eCgxhjdq4
	 762F7skGcgIEwPoZllWpTjHqDbwM6qaprHCZ9l7Qb9sJakazxtsO/5EeHjax/YUj8K1fM
	 20CyOnna9MXFf1p6FzLnV9xA9JxWCu21JqM72BGsWAJ9RbjqDhJAehmxEpxBQeCi4JtMv
	 DaT5dwNGlph0Gwgy08qZcLGWYXqAhiJ+xKNKikUcSFu17aTgyEgiX5Si9AwcbJy4Djg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYPJ5ZUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2745E606A31A;
	Wed, 23 Dec 2026 04:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYPJ5ZUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 955001F000D9;
	Wed, 23 Dec 2026 04:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999473;
	bh=BYgAEA2KiAWNJNX/DzGLMfQA7C5eD/tVsvtN9vYFB88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYPJ5ZUh91CyC5t5GRniuhC9eCaciBaI2Y5l6/97YAr7y/LpOM+jBXKjzspRFfygp
	 iBXdNLxakQ8t0dIIR/2kT/Tagm1u9GFynB79k0VRhVtaIhngbgLtccqDJ7J7UF3Oh4
	 eHkvSWk7ANbYoX3fGymiC20KOkjaof66xbnrLmvgfyUm3rACWmzYhmCeODWxbe2B2m
	 XuZYSq2OeyuN/AiU+xWvMDES9/8C+2C+mg70Q+Ge3cjWz6Ru/rrINm6Kgc5XvkQfaM
	 JZ9UQg2FqUeUwKau3xLt0C/vOXFyiRmERVcF0ldyjIA3Uhj7p2BLc7KfALZ0+rSmkT
	 1cKGy/w9dHXQA==
Message-ID: <sashiko-outbox-285467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 43/86] KVM: arm64: pvm: Trace software timer expiry
 and IRQ line updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-44-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-44-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:17:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] KVM: arm64: pvm: duplicate TRACE_EVENT and stray spaces in
  trace_rv.h
- [Low] KVM: arm64: pvm: missing linux/kvm_host.h include in trace_rv.h
- [Low] KVM: arm64: pvm: misplaced load/put timer tracepoints in
  rv_timer.c
--

commit 6f9cdf1c9d14b7b2b6bc97ff85c7c11035eaae1f
Author: Tong Lu <lutong14@huawei.com>

KVM: arm64: pvm: Trace software timer expiry and IRQ line updates

This commit adds tracepoints for the PVM virtual timer to record vCPU
load/put state, timer emulation decisions, and hrtimer expiries, and
reuses the common KVM timer IRQ tracepoint when updating the IRQ line.

> diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
> index 23952e01dd81a..835e46f48b4d8 100644
> --- a/arch/arm64/kvm/pvm/rv_timer.c
> +++ b/arch/arm64/kvm/pvm/rv_timer.c

[ ... ]

> @@ -217,6 +222,8 @@ void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
>  				ctx);
> =20
>  	rv_timer_emulate(ctx);
> +
> +	trace_kvm_rv_timer_load_state(ctx);
>  }

[ ... ]

> @@ -268,6 +276,8 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
>  	if (unlikely(!timer->enabled))
>  		return;
> =20
> +	trace_kvm_rv_timer_put_state(ctx);
> +
>  	/*
>  	 * Cancel soft timer emulation, because the only case where we
>  	 * need it after a vcpu_put is in the context of a sleeping VCPU, and

[Severity: Low]
Should trace_kvm_rv_timer_load_state() and trace_kvm_rv_timer_put_state()
bracket the timer work so trace events stay in chronological order?

In kvm_rv_timer_vcpu_load(), calling load_state at the end always logs
kvm_timer_update_irq and kvm_rv_timer_emulate before load_state, and
because rv_timer_emulate() arms ctx->hrtimer in HRTIMER_MODE_ABS_HARD,
kvm_hrtimer_expire() can also preempt and log before load_state.

Symmetrically, calling put_state before soft_timer_cancel(&ctx->hrtimer)
allows kvm_hrtimer_expire() to log an expiry after put_state.  Moving
load_state right after kvm_rv_timer_unblocking() and put_state right
after soft_timer_cancel() keeps those events inside the load..put window.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/trace_rv.h b/arch/arm64/kvm/pvm/trace_rv.h
> new file mode 100644
> index 0000000000000..3558c09407ac8
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/trace_rv.h
> @@ -0,0 +1,100 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#if !defined(_TRACE_RV_ARM64_KVM_H) || defined(TRACE_HEADER_MULTI_READ)
> +#define _TRACE_RV_ARM64_KVM_H
> +
> +#include <linux/tracepoint.h>
> +
> +#include "rv_timer.h"

[Severity: Low]
Does trace_rv.h need to include <linux/kvm_host.h>?

The TP_fast_assign blocks below dereference ctx->vcpu->vcpu_id, while
rv_timer.h only forward-declares struct kvm_vcpu.  This only compiles
because rv_timer.c includes linux/kvm_host.h earlier; including
trace_rv.h on its own fails on the incomplete type.

[ ... ]

> +TRACE_EVENT(kvm_rv_timer_put_state,
> +	TP_PROTO(struct rv_timer_context *ctx),
> +	TP_ARGS(ctx),
> +
> +	TP_STRUCT__entry(
> +		__field(unsigned long, ctl)
> +		__field(unsigned long long, cval)
> +		__field(unsigned long, vcpu_id)
> +	),
> +
> +	TP_fast_assign(
> +		__entry->ctl			=3D rv_timer_get_ctl(ctx);
> +		__entry->cval			=3D rv_timer_get_cval(ctx);
> +		__entry->vcpu_id		=3D ctx->vcpu->vcpu_id;
> +	),
> +
> +	TP_printk("   CTL: %#08lx CVAL: %#16llx vcpu: %lu",
> +		  __entry->ctl,
> +		  __entry->cval,
> +		  __entry->vcpu_id)
> +);
> +
> +TRACE_EVENT(kvm_rv_timer_load_state,
> +	TP_PROTO(struct rv_timer_context *ctx),
> +	TP_ARGS(ctx),
> +
> +	TP_STRUCT__entry(
> +		__field(unsigned long, ctl)
> +		__field(unsigned long long, cval)
> +		__field(unsigned long, vcpu_id)
> +	),
> +
> +	TP_fast_assign(
> +		__entry->ctl			=3D rv_timer_get_ctl(ctx);
> +		__entry->cval			=3D rv_timer_get_cval(ctx);
> +		__entry->vcpu_id		=3D ctx->vcpu->vcpu_id;
> +	),
> +
> +	TP_printk("CTL: %#08lx CVAL: %#16llx vcpu: %lu",
> +		  __entry->ctl,
> +		  __entry->cval,
> +		  __entry->vcpu_id)
> +);

[Severity: Low]
Can kvm_rv_timer_put_state and kvm_rv_timer_load_state share a
DECLARE_EVENT_CLASS() with two DEFINE_EVENT() definitions?

Both events have identical prototypes, fields, and TP_fast_assign logic,
differing only in three stray leading spaces in kvm_rv_timer_put_state's
TP_printk format.  Using an event class avoids duplicating the generated
ftrace callbacks and removes the stray spaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D43
