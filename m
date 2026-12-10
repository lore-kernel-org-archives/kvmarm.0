Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901734;
	b=m16peeICwGM0t4w1FYBiKKVEwqWsPQCHWk6XVqjZXwmq0v49/JtInQCBrlgSGuWLht6L
	 gIFT3kqH5uOksdnUnHvOb3antfn+1rhz2HfXNr6UnsucQmHIR326yF21H3BkufE4083g4
	 UwCmOLr5SpkO1wnT3QA+IrUPn7Ze41VSF2gbmssGeqOrm+UiM/F9f1tISUTz5ESkmy0NK
	 iD5mNSqMQkBwnwDNx4zmg0HRTrg46h920K46osK7pWbJYXsV/yO9yMM9bgyWzLzZd8pWm
	 DHW5pCHwV/ZjxWrzt6XZSjue6B8CUdxQM+AxW+QGb7/HJ0LnMGnSURzaxLdcnHrzYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6Chi9ivBf+PT8pdCGoCd1lcUmCp+CXhgWvk7u2zCyIM=;
	b=nILCuDbt0idVjiPX8qUYfOG4ULHQS34QIraSDMDWFxI1HQzFdn9pIYXTnfgd4tKvpEtX
	 9uT7Vq/X8bJO55fL0doMqJ8ybN40S3NX+EKQjAU3h6JA9qRbIfHodoku50isWc6wQ+lZp
	 qzCKwERhd7q/9Dn0bn8+KtiXBqj2vTK7gEgJkchUmdv8tGNsE34zBRQiEjhl29sn+Yyr1
	 hRtF84qIZnNKwynJqSVtG2O2O5la4u8DvlBfuF2nBvZ+Vv34OKi5RcOKSnR+Z8nyYmHi3
	 AMzzAdEblL84LQLC11b7vE9j2o2cOjoGpxqM6+n4TbfOBK2bRVuJjz9xEa1bpzZwWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+iU+Mj+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C46606A31A;
	Thu, 10 Dec 2026 11:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+iU+Mj+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E710A1F00936;
	Thu, 10 Dec 2026 11:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901734;
	bh=6Chi9ivBf+PT8pdCGoCd1lcUmCp+CXhgWvk7u2zCyIM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T+iU+Mj+42q3Kgo6H2cfrVFBfsViAqmn1TRlhRlKTCnDnTQ3GR0rhNh8Rv3Mr57qo
	 RSAawGdPvA9lsd4ibZ1AbucntuDD4ay8c53Zby+lUDh1IJweLUnJWDFLlHWRnpw6b9
	 yX9coebgBm1lm9OlEctfWY6ApHs9yFgIen8+9Mb4b6BDXMmdKonzO1xrNzL17uD86z
	 y8bTFZqdOp3yddf4/9Il0Up5LNKgHmTn8CMPzNcL4D+lfDguIwzWIirY0EBxqKNLnd
	 6qyHff7/gbpMb2TXIDrCrAgN3BePLGQh+0e//Q43dTtbsJjVHdznIeD/aR3eAzOEkN
	 nJDmdZOIoV52w==
Date: Thu, 10 Dec 2026 12:22:08 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org,
	tglx@kernel.org, radu@rendec.net, sascha.bischoff@arm.com,
	oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com,
	wangzhigang17@huawei.com
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
Message-ID: <axqLYP5C5WHfAhDr@red-moon>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
 <axk42VnJmO_C7KY4@red-moon>
 <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
 <axptcp8LWUyysHLs@red-moon>
 <86y09xv4sx.wl-maz@kernel.org>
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
In-Reply-To: <86y09xv4sx.wl-maz@kernel.org>

On Thu, Dec 10, 2026 at 09:54:54AM +0000, Marc Zyngier wrote:
> On Thu, 10 Dec 2026 09:14:26 +0000,
> Lorenzo Pieralisi <lpieralisi@kernel.org> wrote:
> > 
> > On Thu, Dec 10, 2026 at 03:40:56PM +0800, Zenghui Yu wrote:
> > > Hi Lorenzo,
> > > 
> > > On 2026/12/9 19:17, Lorenzo Pieralisi wrote:
> > > > On Tue, Dec 08, 2026 at 09:09:04PM +0800, Zenghui Yu wrote:
> > > > > @@ -15,11 +14,22 @@
> > > > >  #include <linux/irqchip/arm-gic-v5.h>
> > > > >  
> > > > >  /*
> > > > > - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > > > > - * table. Systems supporting only a 1-level IST table aren't expected
> > > > > - * to require more than 2^12 LPIs. Tweak as required.
> > > > > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> > > > > + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> > > > > + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
> > > > > + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14
> > > > 
> > > > You should not mentioned 2^12 because you are making the check generic on the
> > > > macro value right ?
> > > > 
> > > > > + * as per the architecture, so currently the table is at most 256KB (with
> > > > 
> > > > Remove "currently" and I think you should also remove "at most 256KB" because
> > > > that depends on the static defined value.
> > > > 
> > > > The current values belong to the commit log, the comment is there to stay
> > > > and should be clear independently.
> > > > 
> > > > Make it generic and explain the reasoning behind it, that's it.
> > > > 
> > > > > + * 16-byte ISTEs).
> > > > > + *
> > > > > + * On hardware with 2-level IST support, it uses a linear table only when the
> > > > 
> > > > s/it uses/the driver opts into/
> > > > 
> > > > > + * whole ID space fits in one L2 table. The table is then at most 64KB.
> > > > 
> > > > "which is smaller than the size required in the linear table worst case scenario
> > > > outline above".
> > > 
> > > Do you suggest something like:
> > > 
> > > /*
> > >  * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> > >  * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> > >  * LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
> > >  * expected to require too many LPIs. MIN_LPI_ID_BITS is at most 14 as per the
> > >  * architecture.
> > 
> > Replace:
> > 
> > "LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
> > expected to require too many LPIs."
> > 
> > With:
> > 
> > "LPI_ID_BITS_LINEAR represents the default number of LPI bits for such systems
> > and it is set as a compile time constant that can be tweaked if needed."
> 
> Absolutely NOT.
> 
> The moment you say this, you'll get an avalanche of AI-kiddies adding
> random config options for that purpose, or bump it up for no reason.
> This is a *reasonable* value, and that's all there is to say.
> 
> I really wish we'd stop bickering about this sort of stuff and get
> this patch merged instead.

Sure, Zenghui ignore what I wrote and go ahead.

Thanks,
Lorenzo
