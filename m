Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055187;
	b=M1FA34r23gnWbbpYL3jprAAQJWbFPz1PWhaH0ndUAezQkT5QEk5jR561awfJRMSBgnRZ
	 SpwvnFfa8GdceQ9LWkXcj65lft6D8r6Gg2Q3d8Kqsqfipwv5A1rl4duh1s8m7uducL/ze
	 BcRomr2Oi4XVKDRZLjKoxXJu5BlBP5P1GlANZerdz0kfm9seBPuadyTw59fx8/OCxAjJY
	 e08YjjHPI71Bkytf7/RWEtEVHfwGRgavRoI2VksdUizlfFJh4U2l48qiTgRm+dIXtTzM9
	 oldM1czzdH56BgF3AbV0wuTFFHrPGqQ3Ck/DwbH1ysI4Q71UjcgCgPwf+/XMWDoHf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gSElQG5VZhSVrl2RxskdpKpgcT43POz2034kLSLqejo=;
	b=w20m6pfQVaUkgxjDvWdVctgpe2BhWyx8jtNd3OmwTAGqzJYnHtv+OVQdWbpWNq4Z972A
	 36hDGOmm24I9bWlW/yIwaGDuhGJURZ++1B/fusL8OuRv0bGgIJatf1qFTb/vxG0skHziF
	 DPuRWxbq8zWJ8gLtIU6JnnEKrwur+0p2W3GdMHI5mhYtpxs5wut5SbyFgTbh5lZXkzWwv
	 0xCDHbA8MYo+FpwWR7P08NXpdxhxu9S7SMD8d7voCDAjy2Q6G6UUX5J5MKeoTy/pKFQGz
	 WXMwrkdMnFevr2Z6ppXbPrgb5jvsvPqtGRae3BNId9StUs8426jaeS3JfAVtjRjqhHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHpEnY5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C876606A31A;
	Wed, 23 Dec 2026 19:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHpEnY5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF1A1F000D9;
	Wed, 23 Dec 2026 19:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055186;
	bh=gSElQG5VZhSVrl2RxskdpKpgcT43POz2034kLSLqejo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mHpEnY5WAWTFj1DYxb1XRfFjT2wVS6ELtq56pBl9+y04lH9aVEYBb2d5Sa5jGEctM
	 Ksi9Ssju+4Eli3kbsJ1vKvPA39fKjcBJOjqK4tJ9X8wPuutNSIu9KclzBznvTlfwIZ
	 md8vP1zjfqNogCrxT38PHELM8Lek90XDCF8tp5Pr8wgetvRA/71jqxDImPg2hwAvAB
	 BlMWJhvRO4ZgOFrSadwv4loHlBhh8ITwXCjTgTOO8gtdBOUK2jlOLLX6XP++KJJA1T
	 gOVjP0B7NL5Hu4npxIiSXexe3N5Y0SGERryq/BL4v+RbnLSLqVVepkip3c4gXMtL2A
	 jVeCxZVWB5BOw==
Date: Wed, 23 Dec 2026 11:46:25 -0800
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Peng Hao <flyingpenghao@gmail.com>, fuad.tabba@linux.dev,
	kvm@vger.kernel.org, Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Zenghui Yu <zenghui.yu@linux.dev>, kvmarm <kvmarm@lists.linux.dev>
Subject: Re: [PATCH] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the
 guest's operand
Message-ID: <aywlEY8K6JjbMtHb@kernel.org>
References: <20261223051019.72591-1-flyingpeng@tencent.com>
 <86wlp02oi9.wl-maz@kernel.org>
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
In-Reply-To: <86wlp02oi9.wl-maz@kernel.org>

On Wed, Dec 23, 2026 at 12:02:54PM +0000, Marc Zyngier wrote:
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
> 
> > 
> > Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
> > Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> 
> Cc: stable@vger.kernel.org
> 
> I also note that your sending email and the SoB tag are
> different. Please fix this.

Peng, if you can address this please I will apply the respinned patch.

Thanks,
Oliver
