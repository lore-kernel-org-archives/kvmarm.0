Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043123;
	b=KR4pWsw2F8wE0urSx5+GSaw16b0sbm1EsWJj+jMOiNvZ+XuSTV8c+/aKpYUH7gL3R0UN
	 9+ICx43SS1sGh5z32AcXntYBvUyPI5TscMmKrV3QhZ3fcxdF/8A0DOlMtGuWexpaCfI6F
	 dEVBlpV3nQtJjZCktCOpCPum3Xb55y1ePHZ0BXTp/8pVFCeyTn+OgICJnNzTW79Sgv7Jk
	 lslTP63lFmS4RKc8I5/8nKiGw0ZiNVbxsASWsGlnBptOBwrQPWqDuGZAaQgvhAHBUQI1X
	 hAQgu5lEVjdcGoNwWq3iOnfpiCicQqRqmZr/SyfcDTwZ0MUlmKFGcQ91Ozt7yKv6/9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043123;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KeOyKyEEi27JEn4CdA5XiIpWvcEJ+ITz4rhvi/imWYU=;
	b=hmLCihXQ0Vzp/9PqW8MzcKLHYOTY/4clnRH/oN3gm9B0f3yA4+rikbxsZvue9Q0ZBQzz
	 79w+lghiv407iqQWmpCtG9KXle5t+9+XgZGXj0VN3OcUehTGDyTFBHs4NPYuK/51YssD8
	 hKGok38M9i8vRPgApd0p3v4Qkzw8+vUqnMvcI41zwqZLFnpl75YH6C9YmHcXmX0UcGEW/
	 3t/wPaV1sklvqqlj7iDqkRDyFnmRQwZe2TSDLWNS68NwxFqR3QXIrYd7FFFToK4CuNGkT
	 I1ricIMqMkp7LKPITXoleDTkP4F7XB2cN/nSCtrL8Z6Fjsvv4gfV85HOoVdl9LP/ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F1JZDaWl;
	arc=none smtp.remote-ip=95.215.58.252
Received: from mta1.migadu.com (out-252.mta1.migadu.com [95.215.58.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54C0606A31F
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 16:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F1JZDaWl
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=jGIXN37GJZaNRAzRQZkUBxY+E8hu99wTyrFNO0LnDKA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798043118; v=1; x=1798647918;
 b=F1JZDaWlTJdrNQ3QdMSyNuPNBnUWOuoRpSBCcBSMxPamUL6ElB7Fut6QIer8Xd7Ulag1PWSr
 kvcf2geR+N3EW7u1yhaB8M2xxqAeYB7p3QyEfjmcrMcCUG82ypDJWpgFFpQOBQDE9vGiULVM0LU
 kaECKBH0ZHEYTghEAP06wHjQ=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5a99ec3ae5585542;
	Wed, 23 Dec 2026 16:25:16 +0000
X-Mizu-Trace-ID: 5a99ec3ae5585542
X-Migadu-Flow: FLOW_OUT
Message-ID: <2eba3a8d-173e-4f5c-a13c-583726fcda71@linux.dev>
Date: Thu, 24 Dec 2026 00:25:07 +0800
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the
 guest's operand
To: Marc Zyngier <maz@kernel.org>, Peng Hao <flyingpenghao@gmail.com>
Cc: oupton@kernel.org, fuad.tabba@linux.dev, kvm@vger.kernel.org,
 Sascha Bischoff <Sascha.Bischoff@arm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Joey Gouly <joey.gouly@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>, kvmarm <kvmarm@lists.linux.dev>
References: <20261223051019.72591-1-flyingpeng@tencent.com>
 <86wlp02oi9.wl-maz@kernel.org>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <86wlp02oi9.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 8:02 PM, Marc Zyngier wrote:
> Please Cc the relevant people and mailing lists. get_maintainers will
> tell you that. Including the author of the problematic commit is also
> a rather good idea. I've fixed this for you now.
> 
> On Wed, 23 Dec 2026 05:10:19 +0000,
> Peng Hao <flyingpenghao@gmail.com> wrote:
> >
> > __vgic_v3_write_bpr1() is supposed to ignore the write when the guest has
> > ICC_CTLR_EL1.CBPR set, because BPR1 then aliases BPR0 and is read-only.
> > It tests ICH_VMCR_EL2_VCBPR in "val", the value the guest is writing to
> > ICC_BPR1_EL1, rather than in "vmcr", the live ICH_VMCR_EL2:
> >
> > 	u64 val = vcpu_get_reg(vcpu, rt);
> > 	...
> > 	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
> > 		return;
> >
> > ICC_BPR1_EL1 only defines bits [2:0], so bit 4 of the operand is RES0 and
> > the test is almost always false: the write is applied even when CBPR is
> > set.  A guest that does write bit 4 gets the opposite error, with the
> > write silently dropped while CBPR is clear.
> >
> > This went in with the conversion to the generated ICH_VMCR_EL2 layout,
> > which turned
> >
> > 	if (vmcr & ICH_VMCR_CBPR_MASK)
> >
> > into a FIELD_GET() on the wrong variable.  The sibling accessors were
> > converted correctly and show the intended split: __vgic_v3_get_bpr1()
> > reads VCBPR from vmcr, while __vgic_v3_write_ctlr() decodes the guest's
> > value with ICC_CTLR_EL1_CBPR_MASK.
> >
> > Only the guest's own virtual CPU interface is affected: while VCBPR is
> > set, __vgic_v3_get_bpr1() returns min(BPR0 + 1, 7) and never looks at
> > VBPR1, and the guest can reach any VBPR1 value anyway by clearing CBPR
> > first.  The 3-bit FIELD_MODIFY() keeps VBPR1 within 0..7 and
> > __vgic_v3_set_active_priority() normalizes against __vgic_v3_bpr_min(),
> > so the priority shifts and AP register index stay in range.
> 
> Please trim this. 90% of the above is totally irrelevant (and most
> probably not written by you), and can be adequately explained with:
> 
> <quote>
> 	4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use
> 	generated ICH_VMCR_EL2") rewrote __vgic_v3_write_bpr1() and in
> 	the process introduced a bug by extracting the CPBR bit from
> 	the wrong variable. Just fix it.
> </quote>

+1

> >
> > Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
> > Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> 
> Cc: stable@vger.kernel.org
> 
> I also note that your sending email and the SoB tag are
> different. Please fix this.
> 
> > ---
> >  arch/arm64/kvm/hyp/vgic-v3-sr.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > index 2dfb5ff9db57..227c078c2e99 100644
> > --- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > +++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > @@ -903,7 +903,7 @@ static void __vgic_v3_write_bpr1(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
> >  	u64 val = vcpu_get_reg(vcpu, rt);
> >  	u8 bpr_min = __vgic_v3_bpr_min();
> >  
> > -	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
> > +	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, vmcr))
> >  		return;
> >  
> >  	/* Enforce BPR limiting */

Good catch.

Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks,
Zenghui
