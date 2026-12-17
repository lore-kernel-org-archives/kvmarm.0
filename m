Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520678;
	b=ua6zx+y6tEZwLBCUWFMPIhXmm1Wy9aLvmc2wws8b8P5IU/B7rqN1lnrX541gOATZX2QT
	 ooTFuEXa/FBTQ2/9kbBR+5ibkY0/o4CsqtCptyUjmEMtzjVBoszcqflUHlGiwViB1V+iN
	 j1fuhaodouno3KLMpVqOjNr4gpGaYFxbS/l5q6iGpg9T1tCQ3Zn47cs7vNcznBgWkgDy1
	 GEGa41yfAxAZBNM7vwtifXrWugLbDEqpyHYX1f4Kkg2ioANnze3jnHh91Vcw4siDoN9ZE
	 AGCO46kg1cZUpi4SPR4KVbOUqj3+rSN+OK7IIAJqXjoXw3m9UxLtqLOS1NCLGUw5t/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520678;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OY1MSlLoU1h/dDLJJlCEf8sFdu02E1kqWI8ooSrJ3g4=;
	b=2AKWjQhfRhkWQYgQVKjj3nvHadbktkJZbsYQO+qeC0XHbGz5TRiPY/Z7Nq3IVQZ7mgfz
	 rgATqpEFH+XDsi4E72s570dQKR3Pki54UaxbUGyQyorgKlG4dMA8n5OdWwMPfDXSe3r4T
	 wvy9uYv5eted5y6n4FlWA/8H+NdUWoUdlhlXpsYOCZPHB1voGqtkRUVpCr8OPbOYkRtk4
	 4dHeOaN6ucIIB9bfw4nLdazMS4RionqUJzDTkI5a0waDJgusbr4gfH25vxf9eRyeG/iRi
	 8mbFB2o6SUt8sns9wCU48DbhhjgiCGj2vskOv8bFEiucEYVQu6e6hNJCbh8PREGb01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=H1djetet;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D07F606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 15:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D07F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=H1djetet
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8FE6A143D;
	Thu, 17 Dec 2026 07:17:54 -0800 (PST)
Received: from e142392.arm.com (e142392.arm.com [10.2.213.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DD33B3F632;
	Thu, 17 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797520677; bh=wdIki6mo3P0omd0M2evEEmVYTkTpyIrvrYj3vlM04v0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H1djetetk6LXVlubVQnD9ThKyoRjTRpX8dMkBHGreGSwnms1wmIydhBuqYjMT4RHm
	 OrpmUuItQH0LERNWDha9XqGnyaaLPyhIym1MC21tKlrX+Y/Ea6pyoBJIcsvuAnJRXA
	 3qVDKZUw8esfSfMa9UBIwF7xmiUCiuyYthFHuQQs=
Date: Thu, 17 Dec 2026 15:17:48 +0000
From: Kristina =?utf-8?Q?Mart=C5=A1enko?= <kristina.martsenko@arm.com>
To: Jinqian Yang <yangjinqian1@huawei.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, linux-doc@vger.kernel.org, maz@kernel.org, oupton@kernel.org, 
	yuzenghui@huawei.com, wangzhou1@hisilicon.com, zhengtian10@huawei.com, 
	linuxarm@huawei.com, pbonzini@redhat.com, fuad.tabba@linux.dev, joey.gouly@arm.com, 
	seiden@linux.ibm.com, prime.zeng@hisilicon.com
Subject: Re: [RFC 0/6] KVM: arm64: Add support for virt TLBID
Message-ID: <3el7wkjf4augutvbitrkrei64zu5sgfux6kj74jxriiztrjpg4@b3ttb3svm7t2>
References: <20261030065617.4090073-1-yangjinqian1@huawei.com>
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
In-Reply-To: <20261030065617.4090073-1-yangjinqian1@huawei.com>

Hi Jinqian,

I had a look through the series and had a few high-level questions.

On Fri, Oct 30, 2026 at 02:56:11PM +0800, Jinqian Yang wrote:
> This series adds virtual TLBID (vTLBID) support for KVM guests, built
> on top of Kristina's TLBID domains RFC [1]. It lets a guest use TLBI
> domains of its own, translated by KVM into physical domains via the
> VTLBIDn_EL2 registers, so guest TLBIs only reach the physical CPUs
> where the guest's vCPUs actually run.

Do you also plan to use TLBI domains for guest stage 2 invalidations
that KVM itself performs? For example in __kvm_tlb_flush_vmid_ipa().

> Known limitations:
> 
>  - VHE only: VTLBIDn_EL2 cannot be written from EL1, so vTLBID is
>    disabled on nVHE hosts.

Does this mean that vTLBID is also disabled on hVHE (and PKVM) hosts?
Would it be possible to write VTLBIDn_EL2 during guest entry/exit,
somewhere in __kvm_vcpu_run()?

Thanks,
Kristina

