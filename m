Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211216;
	b=qt0zTdv6g5gyLUB6UeSPHZSFYs1XgHVbsVqPvDemTPn4bOCOT/gqK8bPVIrofw4hIWxV
	 x9oJhVfYRLp+e60c0lsfqcAofPwxZmSz2Ozae2DkfBFE0ScjF9b06pz+oWawIl509RVAR
	 /4b7kEVWH3iMTjz+69kG6gmIpQhfZCmEOHMfPTXLr5U9XD2IsSY4ikjGjTsFV0D30dwMi
	 Ceb3yptGEr/hmla/UpaDIHxp6TKzlGsGkl9IM89e3zc/2SOypPEe2KvU7rhv3IpjeKGgH
	 c/pMpohEm5hlyY0WnD3CCXDiG1sc/3SJmlSteOM63Puv19TZmsgZi/+ZBQB6ZDumdyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211216;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yaJgBrpUrLI1QAHwcmrMo6nwJx7kNpmjOkxorGVm0EQ=;
	b=I6ZuqP03SjKCo/9VxciI86MwL271v4sRxPJ4DgB38JFrvQ+5NfRlxWw21S9uctz0Bmc+
	 NEy6J+v6VRqz459U+7HfhTTO3P7PNrv8E311WfS/ii8aTKxrVqhlv8VSbTyD+DKjATPRp
	 OXnUpSCzKKPxSJ6q0ULWLXrsE+55OTl2ttS76sBPIy+Ty3TXXJhQUMIApRaMYXVQ/zRsy
	 qE53abA69SZg70iB2ttRmC2tBoAHoWX3llWEODFUdnFLbFDni0Do27fjjXA+CfqGmBipK
	 ARHz/nYcFwS59HQYbhQ1ihb5dummIX8vjtxAwXJJ04mu5wmEO2lYq6lDYe59OdL4GXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Lv3rJUK3;
	arc=none smtp.remote-ip=139.138.36.225
Received: from esa10.hc1455-7.c3s2.iphmx.com (esa10.hc1455-7.c3s2.iphmx.com [139.138.36.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1999606A31D;
	Mon, 14 Dec 2026 01:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1999606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=Lv3rJUK3
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797211215; x=1828747215;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kDDs/V4gwwkQ4PEf1CQ6+Lsvme4z2i1BZsEUmb8Yhxk=;
  b=Lv3rJUK3AIkiS4FjANtEj9IwbX12fm3DCd8PRMDrmF8bktG9H730NTGy
   QQcqYqjQ1RZGR02GDGMgZn63PiteYG/jnfCfshR1wLZ2wKjwQzrnHpWcf
   1HblX5wegPioUFs+8aOmhpABm6+YtKeXDMhYetVEiQY1J0ghK81i0oRwC
   bmMieop5IMnA+52WjLsE8rdhPx+yTmG+4xTOUFUf0SbZaSt5OBAKcGyi3
   gY3JSHP35trRlR/f0AwpExnC1ybUxJExlHuHK7dyX/QRh5ZFLNpLOQ/tq
   Z/8WtbLHCIbK8VUHO655RVdkE0/lzhHfQuqeP3qe2jY17N33XNoJonIgJ
   g==;
X-CSE-ConnectionGUID: Oz/eRgDgQgKBKaYUHZggog==
X-CSE-MsgGUID: Y7GFpeFNRMe9BAm5aoDahg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="251481220"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="251481220"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa10.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:20:08 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 3467DC00423;
	Mon, 14 Dec 2026 01:20:08 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id E7F5F1800259;
	Mon, 14 Dec 2026 01:20:07 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id 3E8D840432F;
	Mon, 14 Dec 2026 01:20:00 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:20:00 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v7 09/11] KVM: arm64: Select protected VM behaviour by VM
 flavour
Message-ID: <ax9EKn4DaFH1Rh_u@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-10-steven.price@arm.com>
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
In-Reply-To: <20261210110722.31693-10-steven.price@arm.com>

On 12/10 11:07, Steven Price wrote:
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
> 
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> 
> ---
> Changes since v5:
> - New patch: select the fault lock, cache, pre-fault policy and
>   stage-2 debugfs visibility by VM flavour.
> ---
>  arch/arm64/include/asm/kvm_host.h | 4 ++--
>  arch/arm64/include/asm/kvm_mmu.h  | 4 ++--
>  arch/arm64/kvm/mmu.c              | 4 ++--
>  arch/arm64/kvm/ptdump.c           | 4 ++--
>  4 files changed, 8 insertions(+), 8 deletions(-)
