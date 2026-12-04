Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406308;
	b=azw8Ft8C4HAqWBNz8D0rARhy9tDjUZiRKNCChv/05AZ+9ynD/Z2hfXRV5KWkm0gwqASv
	 6r+RqdjbgSxjmhV5u72Y4fjbQNNWerhXPrJ7FJ1nEDk5oOftJe7GX5cQScI5s/gq1/bIu
	 vOiuHv/Agx0O56afV1P3R7defkb59N2/LELEW6tyyckYMqnCaOEL1cWbKKqMYOdJb00eh
	 zKA7DcYVKKmgWDWpVWy+GMRJg8i0fj23VQ8fnsiVRwC9REO2tk8++U7HTnOZONJKsgXou
	 CvbBbR6TLfInmT3oI8hB901N7qf9Hzj0r/gFZNgv4rKmdc8hc2eVhqT28cf72z0SoSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iG+6ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=;
	b=TFUjlTnz5kxxF2fOn7XJhBaI0bXHMrxppe+cd/EDbpF/LnqnQNNDgmRmPSXFB6Hf0glu
	 PqxwVJLc7FG0oBfXKhUrGAgixUo1wi7AH//KaGcQ4PfItA7Ky9H/GAEupb5zm2zUGP7av
	 txh4irDp6fE3I5DX8BxslBftLvMmwlhDbgK7aYDUI5I0Z0eomGPoVbMl3EB0bofMOZB3t
	 5aLHd7KYE/zEMUWlrNfJNp1XQSBXebgrvuam1gXcQ12shC44ImALBGA+B/difgiBTUNDN
	 ma5Lp01c2S+xuL80/Z7ZRom1FgRUWouNRw1pch5+XzFYaLiLnb2xrqM2Ciw+1fwfsow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.columbia.edu;
	spf=pass smtp.mailfrom=columbia.edu;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=PErpIxbI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
Received: from mx0a-00364e01.pphosted.com (mx0a-00364e01.pphosted.com [148.163.135.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876B1606A332
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 17:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876B1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.columbia.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=columbia.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=PErpIxbI
Received: from pps.filterd (m0167069.ppops.net [127.0.0.1])
	by mx0a-00364e01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Hg8bq904652
	for <kvmarm@lists.linux.dev>; Fri, 4 Dec 2026 12:45:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=columbia.edu; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps01; bh=iG+6
	ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=; b=PErpIxbIad7TTQmYLoAS
	dua/lxUvY1SR5MPRRg/svvdEYLmv8YOHged4KRTujtpR5GR0Rq9gwbvGRe5XuCRH
	LQxLJhRks44WYXetcebeKAkoSn/XkeqITQRfsCqd8iSuf6N+i6Ih9aSbp4wgTYG9
	WbKX5VWSWA4JG60tGAe1p16GM/mpjm/dzfQLTxdQr8AWc85AGyP1aT9TaweGz7we
	uHVjADMPC7oDXVfaBh68YeE+UHiwGnX2QBqBe1ZZlnH/brvI7A6odggRF4U6RP40
	Q4lHNW/1p6oY8cwA5k+6mDyEPdW/jPlzgc2WFkvWbBtWFJuiHG9P694Bqb71KMKz
	ng==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-00364e01.pphosted.com (PPS) with ESMTPS id 4jbq92v8mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 12:45:00 -0500 (EST)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b155f4eb8eso14089757b3.1
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 09:45:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406300; cv=none;
        d=google.com; s=arc-20260327;
        b=VfmVRMCLkQMVKkeYiwa3MJp12kpUd3sPtm9aIxueVaA+m+6KpZJZuEMSLcF/LYMHVB
         +rDkAN6vWkKDXgRiWMxCUg9Xmu+1EPQDzq1UebyYGcuPBNos28vIUU8WHtPMOFNrYI5i
         KtKjipaHNCNndGzlprmZnO0aQR6hokxIHBu05EK+zQ0wWLiEYiw/1J+AQOKW5khBON0y
         2E+6R9WE6kHLH6R0+xNhLkASCa9d7DzFC2g7l3DbXIk3VwrJDscvb93K55vdK39kubCS
         yEosd4Emql4OzwTqJD3P/DPF76jPBHFtuCGTvzJxUqRKwWqWdqzQ8Timvr4rtgrrkpn9
         Kpaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=iG+6ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=;
        fh=HhTV4G5+xnJ3thQDc6cpcOYMN3AitX7qB0zPfKB89LY=;
        b=LMh8GzAa57aSid66UsuRyVTbRawX4UPkTRk/8jV2kzJMxJHtM558HiwhNqJ6C0HYXu
         cKNDTWJPQEYMcr6a0eKfs0FG/lOHyIzTWia3HSVwRA93KqCGXfRYl0GBqE2kwrLecQji
         U+yG94WnDtDoN82cZ9SNXzpQ6KCFv+rvSlbgKluoZLrmtcvZ3p+k5Ar0G96JaBQTQLvn
         CGQ43zIZxaN3Q06W+tpYT7PUni6aGZfvGSW7FlnrDT/mHvj1uU4Ai5Q2G5/idx7eMf37
         MgjOT8WnGVyFd66a9drcgjJayJrWq9JO+D7onfnb9zheRToolmGyQccQ/l8bEzpu2aia
         hi9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406300; x=1797011100;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iG+6ByW/bSKaVmUrz56FaEGMCgQQPdVZfbEkel/c4Tw=;
        b=K1sQytARqpgqK/qsI/YvXNKIif4Kh/5g0LQB50EbAX5sNdk0kJwIXMGcB4WJR+iX4R
         Cw14kMg9OWW8748ziV2utLFkITMxH3/Wgjpq3nauLfikj8YKbxwMu7EyXe+I0aGie2jE
         vGj6xlkRGeiUMvZln4EJ3vNo+HvyFfFb3QC94fYcP6ZaUqi2Oat8Njy1QzqpAo0/Y56i
         2y4p+6o8zxQTQiVgiWeT6qw3n6LGn5wAQbo+tmHH6DtLVWw/liU/fBgfm73hzbjWqI6h
         Zed+6FdSJDiO1wd8Yo8wNR88tkmrKq8xmnDSOWaIs4sxE6jAq7OFCJsFZ/BWddYeTpSL
         J3BQ==
X-Gm-Message-State: AB4q+uEVK7LhnGc6KhipiUZqxowIKACiw5mWy+PLOrv0yhjK0vRuMg0s
	RKlvYRQqixg+quCKwK1RxDkbnHwzyl+nUlDQchhl7wEIG9mcCVUs7c3KtCx6Ip18HvYoImrsTEa
	uaz9AMUFE010KPMSJ5X53xyMK6/1ueLsniqt+Izjd22vkADWk1OL7dhdVRoBoRjDivzH7U4hyE7
	TYauKLoVz1i1NlN5AzldCsr5QJdgGp
X-Gm-Gg: AZFdTZftzAv7EPgU7h/NvRd8ox1OU67vJnz30MxQCf/b+4+0GDCCwUsmsgcRYaZG4zx
	zsRmZEsXIpsJyh8lz0DlhBI6dbmA38G+gbcHDWKbNyoYRSn7itNx6XNkPHtKFOwb/7d4bJRjuhY
	7uFGZkzL6NXV7rMv/0Z3wkO8TcVB2Qm4oHCRqgtyuF/E7B5Env/Oc8d2rZGvk3c1itny4JCZGBa
	wPtiaWJRZB/+L+GWYTeH8T7dT+JDbH+aAeTLgUcXWotKDubTi+SWafCyRwzFv7W5iSToHDgwcOU
	x+kOyG6wqmYAvaCO9RUgfVKZP1SYdaHv5A==
X-Received: by 2002:a05:690c:601:b0:8b4:cd57:6e72 with SMTP id 00721157ae682-8b66063ae00mr11158577b3.11.1796406299790;
        Fri, 04 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:690c:601:b0:8b4:cd57:6e72 with SMTP id
 00721157ae682-8b66063ae00mr11158507b3.11.1796406299403; Fri, 04 Dec 2026
 09:44:59 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.edu>
 <sashiko-outbox-250322@kernel.org>
In-Reply-To: <sashiko-outbox-250322@kernel.org>
From: Xuheng Li <xuheng@cs.columbia.edu>
Date: Fri, 4 Dec 2026 12:44:48 -0500
X-Gm-Features: Aa3M54pEWb5M--DGC1nesCkKPFIsxVjWLMQb6oKRCBDBF-LPcRcH1RF76z-e9jI
Message-ID: <CAPOPQMA9jvAfmh1Z1AJX=_=fJ0eSB=zB6UDco7geoVFx1uJqYw@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: vgic-v3: Use the minimal BPR for the emulated
 active priority
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
        Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: h3iGZEOPAC4PehMiBiNtg0XlDT65uugQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX2Bg7L5MmZ89Z
 r9fNsKZOZY4Fo3+6hvePzDZNKIM8k9o9ojnTqgj3z0YcQaA6w3Ip4jxyKAYzKTwFWPqpB1VxM7W
 E3926p3TIwTMGgdsTJhKsijKfxEh6R5CWm/A/Fj/nHjA6uul+dIE
X-Proofpoint-GUID: h3iGZEOPAC4PehMiBiNtg0XlDT65uugQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MCBTYWx0ZWRfX90hBSCJCOLeR
 oIkQsnsjg/N9vh6PcE6+3FnVkyQ1e23HigwfI03kHitFiwHDRGvg2YxdpqK5AFL70lGD62lWwHe
 EbUsZwsCiMEq6xKhBwgSae3xA7DTqxP0Q5WVbeKFGhKAXLWcQcWgJmtN48hG76NmUhoA8aXxoSS
 XSjdEYkIe5g8UJhcF40Fif6yKcWwu+AmWidsJTsxb+BZVf/6gVIsbs8GOfWQXotXaseLbNJZRkp
 OfHsZAhHR9RBVhGOlVCF9n/A4ZXWrlMvEddgyoEBYcEi9C5XhHGR+EGZhJIzw2Z5cHE65ZLSW7A
 dZl8h2+uvfjxhjCX8wWsDHi6O9wmdS8ZTbLX4BMBa3rd5ixbXdLCwUhyoyOTQReO+ZgPtOXBnZA
 jwTmajf7Ao8Te6NYNRUeEdyXSitLvq/n4z+beZinenLIQZgAUohCuQNUc4rwb2lhOXP8Z9s4Gvg
 zyW+MJ+d9HCXD9+pIqw==
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b12fc1c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Da8U98TiO7q1upZEImrf:22 a=JR4YdQiviy7OQf72WyZ1:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=tcd1rHyHMJY0m_2xGo0A:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11986
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=10 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=10
 lowpriorityscore=10 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040070

Both points are right: this version only changes the recorded active
priority, and leaves __vgic_v3_write_eoir() and the preemption check in
__vgic_v3_read_iar() on the old BPR-masked comparison. Please disregard
it; I'll follow up with a v2 that fixes both.

--
Xuheng Li

--
Xuheng Li


On Fri, Dec 4, 2026 at 12:32=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to consider: - [High] KVM: arm64: asymmetric BPR masking in __vgic_v3_re=
ad_iar() preemption check - [High] KVM: arm64: BPR mask mismatch in __vgic_=
v3_write_eoir() skips
> ZjQcmQRYFpfptBannerStart
> This Message Is From an External Sender
> This message came from outside your organization.
>
> ZjQcmQRYFpfptBannerEnd
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] KVM: arm64: asymmetric BPR masking in __vgic_v3_read_iar()
>   preemption check
> - [High] KVM: arm64: BPR mask mismatch in __vgic_v3_write_eoir() skips
>   LR deactivation
> --
>
> commit 4db6cbe64dc25717be9406f747d530f50d9a2d05
> Author: Xuheng Li <xuheng@cs.columbia.edu>
>
> KVM: arm64: vgic-v3: Use the minimal BPR for the emulated active priority
>
> This commit stops masking the interrupt priority with the guest's current
> BPR in __vgic_v3_set_active_priority(), normalizing the priority directly
> with __vgic_v3_bpr_min() before recording it in ICH_AP{0,1}R<n>_EL2.
>
> > diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-=
v3-sr.c
> > index 2dfb5ff9db575..ef8f003cd52f9 100644
> > --- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > +++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
> > @@ -669,14 +669,13 @@ static u8 __vgic_v3_pri_to_pre(u8 pri, u32 vmcr, =
int grp)
> >   * matter what the guest does with its BPR, we can always set/get the
> >   * same value of a priority.
> >   */
> > -static void __vgic_v3_set_active_priority(u8 pri, u32 vmcr, int grp)
> > +static void __vgic_v3_set_active_priority(u8 pri, int grp)
> >  {
> > - u8 pre, ap;
> > + u8 ap;
> >   u32 val;
> >   int apr;
> >
> > - pre =3D __vgic_v3_pri_to_pre(pri, vmcr, grp);
> > - ap =3D pre >> __vgic_v3_bpr_min();
> > + ap =3D pri >> __vgic_v3_bpr_min();
> >   apr =3D ap / 32;
>
> [Severity: High]
> Does removing __vgic_v3_pri_to_pre() here break interrupt deactivation in
> __vgic_v3_write_eoir()?
>
> arch/arm64/kvm/hyp/vgic-v3-sr.c:__vgic_v3_write_eoir() {
> ...
> act_prio =3D __vgic_v3_clear_highest_active_priority();
> ...
> if (grp !=3D !!(lr_val & ICH_LR_GROUP) ||
>    __vgic_v3_pri_to_pre(lr_prio, vmcr, grp) !=3D act_prio)
> return;
>
> /* Let's now perform the deactivation */
> __vgic_v3_clear_active_lr(lr, lr_val);
> }
>
> __vgic_v3_clear_highest_active_priority() now returns act_prio
> normalized only to __vgic_v3_bpr_min().  With ICC_BPR1_EL1 =3D=3D 7 and
> priority 0x78, act_prio is 0x78 while __vgic_v3_pri_to_pre() yields
> 0x00, so __vgic_v3_write_eoir() returns early before clearing the LR.
>
> For EOImode =3D=3D 0 interrupts and LPIs in List Registers, this leaves
> ICH_LR_ACTIVE_BIT set (and skips gic_write_dir() for ICH_LR_HW
> interrupts), wedging the interrupt active even though the APR bit was
> already cleared.
>
> [ ... ]
>
> > @@ -752,7 +751,7 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcp=
u, u32 vmcr, int rt)
> >   lr_val &=3D ~ICH_LR_STATE;
> >   lr_val |=3D ICH_LR_ACTIVE_BIT;
> >   __gic_v3_set_lr(lr_val, lr);
> > - __vgic_v3_set_active_priority(lr_prio, vmcr, grp);
> > + __vgic_v3_set_active_priority(lr_prio, grp);
> >   vcpu_set_reg(vcpu, rt, lr_val & ICH_LR_VIRTUAL_ID_MASK);
> >   return;
>
> [Severity: High]
> Can this asymmetric BPR masking in __vgic_v3_read_iar() let lower- or
> equal-priority interrupts preempt an active interrupt?
>
> arch/arm64/kvm/hyp/vgic-v3-sr.c:__vgic_v3_read_iar() {
> ...
> if (__vgic_v3_get_highest_active_priority() <=3D __vgic_v3_pri_to_pre(lr_=
prio, vmcr, grp))
> goto spurious;
> ...
> }
>
> __vgic_v3_get_highest_active_priority() now keeps bits below the
> current BPR while the right-hand side masks them off.  With 5
> preemption bits and ICC_BPR1_EL1 =3D=3D 7, an active interrupt at 0x40
> is preempted by a lower-priority one at 0x78 (masked to 0x00).
>
> That sets a second APR bit so the preempting interrupt's EOI clears the
> higher-priority interrupt's bit instead (and equal-priority preemption
> aliases the same APR bit).  Masking the active priority with the current
> BPR as well needs to preserve GICv3_IDLE_PRIORITY (0xff).
>
> --
> Sashiko AI review =C2=B7 https://urldefense.com/v3/__https://sashiko.dev/=
*/patchset/20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.e=
du?part=3D1__;Iw!!BDUfV1Et5lrpZQ!Uk84SO-dcQK0c5Iex2KyHDghOFA4jfO1blQQsZ9OXF=
6dFIocnfNtHjyHJGCxw-dPbzApoSuwy6m8E0NhM38J7cHHb6Q$
