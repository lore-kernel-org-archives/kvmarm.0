Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698014;
	b=ZPoQTdZk9+kkkeL8Iedgm+DpAzo1ik32SfOP0n5Gq7mepTdEMBUghkFoNmAFYuWeKUDP
	 g/WsZWfApTBoHG7GV2PLkW+0UhDJgzWKwNx9+Ym0Fb4L1Le6Wc3WHViRmrFU7gJYH+CWS
	 CXdwOLIVOuaa3REeB84Z7v1Mw94gj0GQMRwhWL6x8CwyG4eYkAXexbzLHQEQCEeFI6Bxk
	 8Kzc9nQ4RA8Kk98Oy1PDL1GZQdM3aOjaho3NKIK4eHOR5JpiSkmvBB83SZG8xSicAHLQr
	 Jfws7lK+XvGtsCdnPgmmYv71lVjpXdK+LXlWVAfUen+xKG6miRErzlP4Gc53Wirl3jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eCGKrLfxQYn3zH+/9l1wDkAnmETVgWxJhhQKZLUdVqI=;
	b=FQ9ICN65cM9eZFgw8mCApzdfuds8NNmN58/WHbc8ZewtgP/y3V2SMdEVlV7wTHyGCvLj
	 CLk5Ui1AkGT1sdkQ8ltI0bJqkGznHb++MJyQNX4Wx7V1VMTPhDOqCPMnVehLtMjzlp6xm
	 Te6ZYc4zi+5tyqXqrKAqaYa78Afj7Nwrh16HSFsB7mkHPsTdow9Iku463NvrtaBqE7EJu
	 YMQ2n/O8GE4D82E8XkLSyg1ouRXg5S//SaqhRAio34GA0+oMFP1osTmC0zXC54CQN5Vn2
	 C6XyFSF/jkcF6BFNf4xSPH1zLZixFqDIVuDmKAP+EyWYsbwl9pLG+KY9ne5QOsM9NAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=JNYtVIQZ;
	arc=none smtp.remote-ip=207.54.90.48
Received: from esa2.hc1455-7.c3s2.iphmx.com (esa2.hc1455-7.c3s2.iphmx.com [207.54.90.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5531606A334;
	Tue,  8 Dec 2026 02:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5531606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=JNYtVIQZ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796698014; x=1828234014;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fXlHOy+DBuQjEjZiMk6fdzWx38zlmgpmYAJwNlzFBEk=;
  b=JNYtVIQZXm5lqd5LQuZELdBYalae8Atd63hU9km90iBCCGcBt2jHE5fi
   uP1QPBRHLGq1BjB4V9Hg6WNtirTUkOZOYNupZjXVZDtY+DcTiivLs0j++
   cnU/GUUyMoP21SmdJzvd3N1nSmt2ofg7/IYjJBrpJbFfRl94SF1GQwHCS
   CxyL21vs3bP01u9Tq4EXEoAlBcaoq+NIG9r7hcGvifSn40ZjJNcf9jO6z
   sCKy/mkIU9x2X8Tvt2TmONiMNVhwcc3qcO4/ugwJh378pmMpL4NX0cPJc
   lHbVbWHqT4JnWdgyPTqe14I8OvNCgpGF69RHX8m3Jg+27J+oNkCBc6tYF
   Q==;
X-CSE-ConnectionGUID: 0GJwKKQLS8+rhUos5jbcrw==
X-CSE-MsgGUID: TxelGH1sS4mKGXgbHdKjPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="264578233"
X-IronPort-AV: E=Sophos;i="6.29,85,1794841200"; 
   d="scan'208";a="264578233"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa2.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:46:39 +0900
Received: from az2nlsmgm2.o.css.fujitsu.com (unknown [10.150.26.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 0242E1C000BE;
	Tue,  8 Dec 2026 02:46:39 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id ABE651C002DA;
	Tue,  8 Dec 2026 02:46:38 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.100.101])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 530FC10003C7;
	Tue,  8 Dec 2026 02:46:28 +0000 (UTC)
Date: Tue, 8 Dec 2026 11:46:26 +0900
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
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <axdvHI-nRQyfRiu7@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-4-steven.price@arm.com>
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
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>

On 12/04 11:57, Steven Price wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

It looks good to me.

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> [...]

Thanks,
Kohei
