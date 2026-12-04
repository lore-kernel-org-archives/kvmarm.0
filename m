Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383522;
	b=LcJon+KLHegym59KQVH0GfTL2YgRVwV9hdSi7goy9+4M7P8vIitTd/nE8lZSEscjUxrN
	 Nb6LTxcwTTbaG57MwUrby/MyeamZllG5Rcywmcon6itJG/02hTzdnmEn8Jt5E/lFwOr8M
	 wFxJQ2dSX4KnRJIfFOsylt70pXUPky/G8Yz7Qo1eak8NwUppCqSbsxySmRK3OvBrRRtAy
	 /n08uy4JVMNqLug5Ohtw2o1ufC0wS+X9Mk4dKyV0pSY8eJXCfyTe2Q21b1Tx9qea7XBdx
	 qYm/U9Pq/Knr5xerZOuOFbpBWmabp71gNK4484uEdPbopCxhLSakyozvSS1NTGR3kOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TCep6vRdhBauonk+acS32ihYZ53/qIj5yx2NKBJ3WQY=;
	b=fumaZcg5s2P3loky+UVjncCfCBFWxCnRGHcWBJySoDAIqYbcBRagM+Y6KN2uoEn4pUZA
	 nPpgVfEWwrVJ6LGRVj2mXqpiB7MEtnRJsYbAjfEwM9y8xPCoCfQ6kaBTZp53+1+M7T6VA
	 ++yRvukXC3wbt9NdbE0aq/77jEO1VzKPkwWDO58m5GinFOVuzozfrLb+TzL3B28bV1WLY
	 ESUIvqP36yfNtkNGBBBg9P+2j5FZXBZ5jdKxs0DsDPyQXC1mi2Pd6DHpnXdzUNuPMYeAm
	 ieFp4ZC5BEtMgy7bFLXYU4eVkHFUE1RQ23A7dcWuRI9qXP/WSjERt8FQ+srjCX7rdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b="eBUaE/By";
	arc=none smtp.remote-ip=68.232.139.139
Received: from esa6.hc1455-7.c3s2.iphmx.com (esa6.hc1455-7.c3s2.iphmx.com [68.232.139.139])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD5A606A322;
	Fri,  4 Dec 2026 11:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=eBUaE/By
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796383521; x=1827919521;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=n413w2omktDViKeuzwtx1oPXZgW4DN8U8VXQvt4xBkg=;
  b=eBUaE/Byl5Ng6fQFTAVw0RkKGqBPonmATJ9sUhPG9eg0fuzYlCUr4dpl
   /qIZaA8NrUCBECbWBYLp3kvX2o71atHU7+HLRXWieytaVNwFmPwPHxpF6
   4ZEmIyv/Gl2Fb6t5QeqtkHI8SrcIAUNWhdpF8Y2EMygol28HFdkV57SIc
   1JS5JxV8OctROqQF2e50QMTzSOjknqTaeeGBcklVaarQMsHd54vnq9TYV
   DwsPoroqGWlWKn0MuHmR3N+9/9Oc/QHCsXB1rEeVarWCyOvorCw2LWbVl
   XY9QFOm2DTBSTRpIKBmnbpeBRxZfiFABO4LbudX1MWQ5tuJAbviBHUn9X
   A==;
X-CSE-ConnectionGUID: EaM7LcORQHKR0Y486JFCCg==
X-CSE-MsgGUID: VcZOa1KsQ92I4hY0c0uvMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="268394803"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="268394803"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa6.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 20:25:14 +0900
Received: from az2nlsmgm1.o.css.fujitsu.com (unknown [10.150.26.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 2D609406C67;
	Fri,  4 Dec 2026 11:25:14 +0000 (UTC)
Received: from az2uksmom1.o.css.fujitsu.com (unknown [10.151.22.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id CAF6EC00D7D;
	Fri,  4 Dec 2026 11:25:13 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.40.253])
	by az2uksmom1.o.css.fujitsu.com (Postfix) with SMTP id 4DA6D1800656;
	Fri,  4 Dec 2026 11:25:08 +0000 (UTC)
Date: Fri, 4 Dec 2026 20:25:05 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, sudeep.holla@arm.com, maz@kernel.org, aneesh.kumar@kernel.org, 
	gshan@redhat.com, jonathan.cameron@oss.qualcomm.com, kvmarm@lists.linux.dev, 
	oupton@kernel.org, linux-coco@lists.linux.dev, alpergun@google.com, 
	sdonthineni@nvidia.com, lpieralisi@kernel.org
Subject: Re: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Message-ID: <axKhzXOwZKl_hnwM@FCCLS0092175.localdomain>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
 <20261203190500.429721-2-suzuki.poulose@arm.com>
 <9894b893-3911-4cb3-9ff5-3bcecca020ab@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9894b893-3911-4cb3-9ff5-3bcecca020ab@arm.com>

On 12/04 09:57, Steven Price wrote:
> On 03/12/2026 19:05, Suzuki K Poulose wrote:
> > Right now, we configure and activate the RMM at boot. This is not ideal
> > if there are no users for it (e.g, KVM is not enabled in CCA mode with
> > kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
> > hibernation. Delay the RMM activation and leave it to a user (KVM or
> > PCI TSM which may use RMM as the TSM for IDE setup). Use an rmm_mutex
> > to serialize the activation requests.
> > 
> > Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
> > Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> > ---
> >  drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
> >  include/linux/arm-rmi-cmds.h   |  1 +
> >  2 files changed, 54 insertions(+), 15 deletions(-)
> > 
> > diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
> > index 77255a90e0a6..8e53d4ff9ade 100644
> > --- a/drivers/firmware/arm_rmm/rmi.c
> > +++ b/drivers/firmware/arm_rmm/rmi.c
> > @@ -15,9 +15,12 @@
> >  
> >  /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
> >  static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
> > +static bool rmm_ready_for_activation;
> >  static bool arm64_rmm_active;
> >  static bool arm64_rmi_is_available;
> >  
> > +static DEFINE_MUTEX(rmm_mutex);
> > +
> >  /* is_rmm_active: Returns if the RMM is ACTIVE */
> >  bool is_rmm_active(void)
> >  {
> > @@ -804,7 +807,7 @@ static int rmi_rmm_config_set(unsigned long cfg_ptr)
> >  	return regs.a0;
> >  }
> >  
> > -static int rmi_configure(void)
> > +static int __init rmi_configure(void)
> >  {
> >  	unsigned long granule_feature;
> >  	unsigned long granule_size;
> > @@ -1081,23 +1084,10 @@ static int rmi_init_memory(void)
> >  	return register_memory_notifier(&rmi_memory_nb);
> >  }
> >  
> > -static int __init arm64_init_rmi(void)
> > +static int rmm_do_activate(void)
> >  {
> >  	int ret;
> >  
> > -	/* If we can't agree on the RMI ABI version, don't proceed further */
> > -	ret = rmi_check_version();
> > -	if (ret)
> > -		return ret;
> > -
> > -	ret = rmi_read_features();
> > -	if (ret)
> > -		return ret;
> > -
> > -	ret = rmi_configure();
> > -	if (ret)
> > -		return ret;
> > -
> >  	/* Activate the RMM */
> >  	struct rmi_sro_state *sro __free(kfree) = kmalloc_obj(*sro);
> >  	if (!sro)
> > @@ -1123,6 +1113,54 @@ static int __init arm64_init_rmi(void)
> >  	/* Mark the RMM is usable */
> >  	WRITE_ONCE(arm64_rmi_is_available, true);
> >  	pr_info("RMI configured\n");
> > +	return 0;
> > +}
> > +
> > +
> > +/*
> > + * rmm_activate - Activate the RMM if it is usable.
> > + *
> > + * Returns 0 on success. i.e., when the RMM has been activated (or is already
> > + * ACTIVE).
> > + */
> > +int rmm_activate(void)
> > +{
> > +	int ret;
> > +
> > +	guard(mutex)(&rmm_mutex);
> > +
> > +	if (!READ_ONCE(rmm_ready_for_activation))
> > +		return -ENXIO;
> > +	if (READ_ONCE(arm64_rmi_is_available))
> > +		return 0;
> > +	if (READ_ONCE(arm64_rmm_active))
> > +		return -ENXIO;
> 
> Since we've now got the rmm_mutex, why do we need these READ_ONCE() calls?
> 
>  * rmm_ready_for_activation is used only in this function and
> arm64_init_rmi() both of which hold rmm_mutex. The write also doesn't
> use WRITE_ONCE() which makes this look extra dodgy.
> 
>  * The other two have some minor justification because we have the
> functions is_rmm_active()/is_rmi_available() which use READ_ONCE() and
> hence pair with WRITE_ONCE() when setting. Although AFAICT those
> WRITE_ONCE() calls are protected by rmm_mutex (they are set in the
> rmm_do_active() call below), so there's no actual need for the
> READ_ONCE() here. My preference would be to switch to the helpers rather
> than encode the READ_ONCE here.

nit:
KVM now checks the return value of rmm_activate() rather than calling
is_rmi_available(). Are there any other callers planned? If not, could
we drop the exported accessor?

Thanks,
Kohei
