Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170808;
	b=AXA43oyXLiR/Amfqrit7Y0v9rCGGOcanT1Tak/+lAXnmY3QA6r4arnmDQFv2lglm6FfZ
	 NBYl7S7KW7ySXa5z2i1sSmM+HTHRKKLj58XNBZisL/oOzba/dlGbcr5fI5jT0oOCQvgIe
	 Yto11C+ls9sRc59MMjVfHN9+NOrRiXtVzBFPdEo1zwFWuTxwbiSPR55xdOb5oXa3q7s6/
	 GBzXypNcmMwtMX0n6Are/7HImh/30NKg2dpLvpfhayzpeSrcp2LbqiqJKswVzFkFBZz59
	 yd7lcYgO9zTJpoHVQBkXwOMh32CvIJ1mzkaIK5SfxBu4Iyb5BhMn3ukVzqpFVXnWSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=J7PxziAz2CKQGF27w+afTPrk5a8I9OS/FnLzxOKEC2Q=;
	b=Eysxi2tGjnPXPIPd7yOrWkoBB1wv4VMlTtrQeKp3fR3+ftlebAQn0hYt84egiEgIGe1I
	 LdMam8CrTVhSoEHXHrFFF9qd26n2rIg7Y83FyRb6um0iTOCgSTVxTE242KoXAZgIdtPZY
	 DclSJxQZki+K3+vH5yr/pLkK1JFFsfNcWCG6XenSApqxyWdYbz59aS5hjD8BJ8mVfxy8m
	 LqzzpAXi7eai3c3pWYKZsyGcHSDQixBlAV3RwSV40uErTLTN9XOUD10RjQkElckaEkIz3
	 hNvdpFaKBXCFtEh2p0962PogBmov66qWNHbS1Y/Q1l6gTnogSF77AHuh8htYx1xgt5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FjDCd/3p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CC1606A339;
	Wed,  2 Dec 2026 00:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjDCd/3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033411F0093B;
	Wed,  2 Dec 2026 00:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796170808;
	bh=J7PxziAz2CKQGF27w+afTPrk5a8I9OS/FnLzxOKEC2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FjDCd/3pN5fxKmAGyZwDLv5PO73fNVBQPiOeOdj8jL1OFBFB+09h1SuigcPsv2Joj
	 y5TABhhoWNy3eo5LsK6t8VNhgcg/EzH3frzBCr8ACT0P+Q7iyxm6xEUI58h7iJn666
	 GwURjP3XcBlXOGhEBmPMuR3mRYm4xhKf27pmT+iOXJP37AzpwUuwd60OTtQBHxhHvW
	 j6ynAvT63gRFdJkLAjbu/zJAgoIHI5ykIfWOrF02FlLUPc854Vu6xE02JCfMtQfEoN
	 vqk8GssPhW8rebMmAUln5FkTpynR4gN9e1A+IpgnIz1EL6fdKQseFVgefxpXQfno9T
	 YuBJxrxN6N+Kw==
Message-ID: <sashiko-outbox-244488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261202001335.2306714-3-coltonlewis@google.com>
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-3-coltonlewis@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 00:20:07 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: nv: missing Fixes trailer for
  kvm_record_guest_s2_mapping() fix
--

commit 529876ab2bddccb2258e29269f467dd215036eb5
Author: Colton Lewis <coltonlewis@google.com>

> KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
>
> kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
> both guest_s2_mappings interval trees. Parallel stage-2 faults on the
> same IPA or retries after -EAGAIN can therefore insert identical
> entries for the same nested and canonical IPA range.
>
> Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
> inserting, and free the new entry if an identical one is already
> present.
>
> Signed-off-by: Colton Lewis <coltonlewis@google.com>

[Severity: Low]
This fixes the unconditional interval-tree insertion in
kvm_record_guest_s2_mapping().  Should the commit message include:

  Fixes: c2778d14cd2f ("KVM: arm64: nv: Track guest stage-2 mapping creatio=
n")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202001335.2306=
714-1-coltonlewis@google.com?part=3D2
