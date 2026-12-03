Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322416;
	b=IHHueffS4LZM7lBsGA2Vp89A98hzJXK9k+Ti+DsYndhijBZkoQDWFH57Y/SjF5n41Dal
	 0OiUeXKDnoFBaf+Vn4WUjNmFdGROdlOMIdioMOC/q3fbVD3BsrdILw4vayXg/4TtO9sLS
	 Lw6x/0/OkhwMfbaIjLeEJOKXXOyRF12HHCXrRgFwEQI25t7kbddjyHKRJ+6nN+nloB+4e
	 dv8Jd39yVos2oKiHmyx/QkF1FvKcMkuGB7U/HfNfuJYOYh6MPc9ki/GKgdDTYqOTI9+RP
	 gDxTl9oLk7Qw5/7gD9X/nVq9AWmgM1Fppm0qcWzMHyBrQy4UxFYjLjpsppi1AIhqyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
	b=gVXNQtniRCNE0XV7TkWlE4/ETWZZjAbX3sVq+isAO/kjSUP8Pcg1JdCDJY79mh2qB4Ov
	 Ni9f5hUAX5Xq8cLZXef75rUU27IOCQfE5r0FIgjHYzfxdOHtcHiBFk/Cyzi1R1YhV+kyT
	 aqXuu5GZOLm4tHWXHIdqIl/FhD7fPCGQQWa9rn1Z9SKH6//WqKHM1Me8xwnhS5n2iK/Fl
	 S8nH6Sn3TyL0yEPm5QKyprWfxfFms5fSEqLpEcXv9XnuGdoyX4Vs+zYgg4M0Qc02P+3kK
	 dwsh8k2EQ3uDw6N8+pxhdou1WY0WFYbo/7iwABpHT06HAYiJWk43Hsmj5stO6252GzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="OcJGK/E4";
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FB9606A330
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 18:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FB9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OcJGK/E4
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4aa0500c979so98373f8f.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322414; x=1796927214; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=OcJGK/E4dBB/Zft0NrOH07AUdrm6BfTEdzLt3vSm5Ph5GOMHJDewbkDN23nnSQSjx8
         DD4zpMbUC2W+ijT0WzkN996RL5OOo23WLbi7dYwECTehVxpG9lOk/wCX7Vf3ucib3xQl
         iEbbsNhC/um0nl5kMgGyC/xlQuWNpYUmdrvAxeM4tsS6sKb9MiYZRWFoaCOTztLMHIp0
         pXmunJ8fvi+26nM23M/ZKLhy4g32V7FBbqHaWsW6iUkFbeQ8rmMZjEMb1BFSMJBq7D9V
         9sRYsJCbF1AzjVZ79pHpnU+z8b1+1zR58sHNH26B/DpudV9Gg1LtApFefRXB/I7zu4Az
         YNZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322414; x=1796927214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvDJ4eBVE2HO8VRrQZnMKX6ipreCNaZ92Ao9d46hd8A=;
        b=fy53TzYWoT1k/oZUVxCQILGP4RgNH+3J8gsvUjQl+PwuH4ZaKoPx12kSq2z1SMOYpr
         N5I+PkZz9PH7sG9UGkhHFZNbu7QweAc2kkkNKpcGudD4oiQW2qRg6vvHXTQbulzyNly4
         FxRv/wrWSDImmNsUXcAY+RxSB6AVRv1U37ZjQAMBdi9vbyXURjXdnLkmVSmCvJCnZfZ6
         Wiw52YdIH3NVGUcoxIg9gkqN8d+xBbf6Bga20n3+pjQ+aZvvlCwhL6WT/du0tQ4+6LOC
         acNi/qJMogcOtyTfcnwhpaW2PbHf6TEn5KKgbRjELs7ZQot5XLl8K4XCGOGTcJlAt2Xm
         dU8A==
X-Forwarded-Encrypted: i=1; AL+hErHuL7H4PtLgZqP7DGS64xLoUiAQaFXN/adtAGTcQ7FQBtk+mGbzdhshrfHxYFYiQ2yEpQBiRFg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/7/141h6etxYym9W+iqMvOxvlgm56EFjSKqA+hcRUlEU/LC5PC
	ZI/oX04WoefjVkAwQIulp4+VEoSeb5VqIKoR29i7yAkB0JKT0uYge9YqZLF/97rP/tSqSkxGIO6
	kQBcH5XmpBog89WuFPg==
X-Received: from wrhm4.prod.google.com ([2002:a05:6000:1804:b0:4b8:1610:67ea])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e014:0:10b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4abb3c37b20mr66869884f8f.34.1796322414143;
 Thu, 03 Dec 2026 10:26:54 -0800 (PST)
Date: Thu, 03 Dec 2026 18:26:53 +0000
In-Reply-To: <20261115203413.eaa54fcba43adc22@chrisdown.name>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-15-tarunsahu@google.com>
 <20261115203413.eaa54fcba43adc22@chrisdown.name>
Message-ID: <9huza4mmnrte.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 14/19] liveupdate: Add feature header to struct luo_flb_ser
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Tarun Sahu writes:
>>+	for (u64 i = 0; i < fh->header_ser->count;
>>+	     i++, fhdr = (void *)fhdr + fhdr->size) {
>>+		struct luo_flb_ser *ser;
>>+
>>+		err = kho_ser_validate(fhdr, luo_flb_ser);
>>+		if (err)
>>+			return err;
>
> I think there's a problem with returning this error as it is. For an
> unknown required feature kho_ser_validate() returns -EOPNOTSUPP, but
> callers of liveupdate_flb_get_incoming() already take -EOPNOTSUPP to mean
> that live update is disabled. pci_liveupdate_flb_get_incoming() returns
> NULL for it, so instead of panicking, PCI carries on as if nothing was
> preserved, even though those devices may still be doing DMA.

That's good point. After looking at the error tabe, Does -EPROTO sounds
good when kho_ser_validate fails?

>
>  From a quick test with an outgoing kernel hacked to set an unknown
> required bit on its luo_flb_ser entries, that is what happens after the
> kexec, in that the PCI FLB is never retrieved and boot carries on.
>
> Could you validate the entries once in luo_flb_setup_incoming() instead?
> They are all written with the same header by luo_flb_serialize(), so
> there's no need to check them on every lookup. Going by the code, a
> failure there would panic through luo_restore_fail(), like a bad
> luo_flb_header_ser already does. If the per-entry headers end up going
> away as David suggested, then this check goes away with them, of course.
>
As per the recent decision, collection entries will not have their own
header instead they will rely on their parents header. And this
validation per entry will be dropped.

Thanks
Tarun

> Thanks!
>
> Chris
