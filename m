Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484701;
	b=kVQfmiXzCOZ/9G7d9m2qmjqf8K26989duhP84s29vAym6uxlU34d8Zv5lzGkF52BVjOa
	 2Strdr/mKn1MI8vEsNbrnzSiMg2SefbVxT11fhPeqqxcE1EL6N8sadrEzYTkDIjx8Ayed
	 xQc6l6pJqtIIcXYFm7UqnCOdtMroOczD+A0dFUDO8yPYojpgjFyLIi4D7SFg/uNKPzDzC
	 +4ySp2uau8itVFL0+z/o/Fq4l5fG0SHkB+9o+MkcPxKyng5V0YfhWb2TTGWRu2OGT27cT
	 XtFwDz1eOFT473yeYccwmps4ZxJJJu6g2Z+WjW8SUtqEopDdNn4CSGBLtGIpC9Sfr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8gviesKU9AEXe8MzITfIphdh8ZOHR/G/UKTV+SxAQ7I=;
	b=f4zx+x2IKlG2ludMT8jv6QoBLZj2vDDwaJ8iewgDyUTblsGxHq/u0CXYSNJ0x4YeYwbl
	 6ziz0enLDad9pHOGu3YT0ECn9ZVu/KrtDBQNxiMoFwwxD6cXZyqWZHm+UBGuBfHMG4N/b
	 KBX22iaOUKBWCcwTyOV9X16gRe+0yw+sBO7jw0dL+naFmq0hzjyGBFNeW2lciDDiIAAuO
	 P0wyrCM+ySstndRWR/K3AenOtzrch2myjtuqkusmMdRmVbu6P0erR9FP3n/Pbp7dkbuVL
	 CN/jFxUrP8MxWoCom4EzWx5c0qRSRst4US8UHYsljO3gYG1X7F+mhA13R6m6MSoBCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=X2Vc7oFZ;
	arc=none smtp.remote-ip=207.54.90.48
Received: from esa2.hc1455-7.c3s2.iphmx.com (esa2.hc1455-7.c3s2.iphmx.com [207.54.90.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A67606A321;
	Thu, 17 Dec 2026 05:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A67606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=X2Vc7oFZ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797484701; x=1829020701;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vNA+tNaK/XAm6xXtjYi0BEgaIudXbgdu5mF+6gC5TCU=;
  b=X2Vc7oFZZxwFEP9g+0AbxGmMX2xe38oQIgn7DSofZ183LDFbtwUc5cYh
   U/zl1zFKh7W9cwxCCdYab2JrNhKtT/H7KuCwOPDJ9UHdujgw/MxUuOOfk
   1lONxDO//L4LBgOr2Xmu5F6EQOlIZJ+dfiA8OsUqWTkM3aL3eJiTf0sOW
   dqzolpLkKSItg7+4hysmIURMmm+ps7A+Sr/onSyY72XNed/T4BMsWX2pR
   A5V/bpDsMgIC/IyHqKkhPnfMWvyyy1uGdGcAL31m++9LvAxVHavhzOmRT
   aOT/5XZgiiTOjJdWogoe+2C1m9xqzrJ47oisLZ/T22JxjAbjpmC2xrz+D
   Q==;
X-CSE-ConnectionGUID: LJZh8jJATQedt4ss8dgX8g==
X-CSE-MsgGUID: LYSG57T1RgStssZ8tfKv2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="265758217"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="265758217"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa2.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:18:13 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 0B43F1000349;
	Thu, 17 Dec 2026 05:18:13 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id BA6571007113;
	Thu, 17 Dec 2026 05:18:12 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id 559641800D6D;
	Thu, 17 Dec 2026 05:18:03 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:17:58 +0900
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
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
References: <20261216161749.161009-1-steven.price@arm.com>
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
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>

On 12/16 16:17, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

Hi Steve, thanks for updating the series.

I tested the v8 integration branch, booted Realm VMs, and ran some
workloads inside them on our real hardware. I haven't encountered any
issues so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei
